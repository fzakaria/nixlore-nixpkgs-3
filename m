From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: add manual config generation
Date: Sat, 18 Aug 2018 04:30:32 +0000
Message-ID: <44923.rc211064764@nixpkgs.nixlore.dev>
In-Reply-To: <44923.rc209690538@nixpkgs.nixlore.dev>
References: <44923@nixpkgs.nixlore.dev> <44923.rc209690538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44923#discussion_r211064764
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -4,27 +4,392 @@ with lib;
> [...]
> +    (mapXmlElement toString cdCfg "DebouncePeriod")
> +    (xmlBlock "PidControl" [
> +      (xmlElement cdCfg.PidControl "kp")
> +      (xmlElement cdCfg.PidControl "kd")
> +      (xmlElement cdCfg.PidControl "ki")
> +    ])
> +    (xmlElement cdCfg "WritePrefix")
> +  ];

I had a go at using a generic representation but I've hit a snag that I'm not sure how to resolve.

Currently I've written `toXML` like so:
```
  toXml =
    let listToXml = list: concatLines (map toXml' list);
        attrToXml = key: value:
          if skipAttribute value
          then ""
          else "<${key}>" + (indentIfNeeded value (toXml' value)) + "</${key}>";
        setToXml = set: (concatLines (map (k: attrToXml k (set.${k})) (builtins.attrNames set)));

        # We don't want to include empty lines in the output as it bloats the XML for no reason.
        concatLines = lines: builtins.concatStringsSep "\n" (lib.remove "" lines);

        # We want to completely remove some attributes based on their value as they provide no value
        # to the output and cause bloating if left in.
        skipAttribute = value: value == null || value == [];

        # We don't want to indent strings since they're usually short one-liners
        skipIndent = value: (builtins.typeOf value == "string");
        indentIfNeeded = value: xml:
          if skipIndent value then xml else "\n" + (indent xml) + "\n";

        toXml' = value:
                if builtins.typeOf value == "list" then listToXml value
           else if builtins.typeOf value == "set"  then setToXml value
           else builtins.toString value;
    in toXml'
```
This works fine for the most of the configuration but there's a particular configuration detail that I don't know how to represent using sets.

When defining multiple `CoolingDevice`s in a `<TripPoint>` the XML expects the following format:
```
<TripPoint>
  ...
  <CoolingDevice>
    ...
  </CoolingDevice>
  <CoolingDevice>
    ...
  </CoolingDevice>
</TripPoint>
```
This is different to every other list in the config file in that it _doesn't_ have a parent `<CoolingDevices>` tag. As a result I would need some way to indicate in a set that multiple keys should be merged inline. I'd imagine it would look something like this:
```
tripPoint: {
  CoolingDevice = ...
  CoolingDevice = ...
}
```
But as far as I understand it, sets cannot have duplicate entries.

In the current solution I solve it by introducing a `CoolingDevices` attribute and then interpreting that as a special case:
```
  makeTripPointXml = tpCfg: xmlBlock "TripPoint" ([
    (xmlElement tpCfg "SensorType")
    (mapXmlElement toString tpCfg "Temperature")
    (xmlElement tpCfg "Type")
    (xmlElement tpCfg "ControlType")
  ] ++ (map makeTripPointCoolingDeviceXml tpCfg.CoolingDevices));
```
However I don't believe I can do this with a generic builder.

Please let me know if there's a way around this, otherwise I think it might make sense to stick with the `xmlElement` and `xmlBlock` based approach.
