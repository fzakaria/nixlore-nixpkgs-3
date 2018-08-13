From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: add manual config generation
Date: Mon, 13 Aug 2018 17:19:48 +0000
Message-ID: <44923.rc209690538@nixpkgs.nixlore.dev>
In-Reply-To: <44923.patch.64223a2c1b1e@nixpkgs.nixlore.dev>
References: <44923@nixpkgs.nixlore.dev> <44923.patch.64223a2c1b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44923#discussion_r209690538
X-GitHub-Login: infinisil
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

I think a generic xml generator would be better than this. Something like
```nix
{
  config = {
    ThermalConfiguration.Platform = map (platform: {
      Name = platform.name;
      UUID = platform.UUID;
      # ...
      TermalSensors.ThermalSensor = map (sensor: {
        Name = sensor.name;
        # ...
      }) platform.thermalSensors;
      # ...
    }) configFile.platforms;
  };
  
  toXml = val:
    # Generate xml value by using the type of `val`:
    # toString for simple values
    # for attrsets use name/value as xml attr and value (recursively). if value is a list, generate multiple with the same name
  ;

  configXml = "<?xml version..." + concatStrings (toXml cfg.config);
}
```
You might want to make `toXML` return a list of strings, representing lines of the config file, then you can easily indent them when you recurse by mapping over them.

I did that for my ZNC PR (its syntax is not xml unfortunately): https://github.com/NixOS/nixpkgs/pull/41467/files#diff-f93a99c1b50dc7cd526921714cb77de1R22
