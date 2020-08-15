From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bind: allow zone declaration in nix expression
Date: Sat, 15 Aug 2020 15:29:13 +0000
Message-ID: <87973.c674411645@nixpkgs.nixlore.dev>
In-Reply-To: <87973@nixpkgs.nixlore.dev>
References: <87973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87973#issuecomment-674411645
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the user input can be type-checked
> 
> I'd rather have the zone checked by a DNS server (during build time of the configs).

The DNS server still checks the format, this merely adds an additional check during compile-time (to prevent failure upon deployment).
 
> Overall it's perhaps a personal preference of not introducing yet another format unless there's some significant benefit, but I might be a little biased due to knowing the zonefile format (though I know lots of nix as well).
> > Also: This format works quite nicely with more complex setups
> 
> I'm not sure whether it's such a big difference; I think nix is quite good with string manipulation, though perhaps those functions are a little more cumbersome:
> 
> ```nix
> lib.concatMapStringsSep "\n" (x: "${x.hostName} A ${x.ipAddress}")
> ```

I guess you are right, it's a matter of preference, everyone can easily write his/her own zone-file generator on a per-project basis. 

To add a **comparison** of the two configuration methods (both would be possible after the change):
``` nix
{
  name = ".";
  file =
    let
      enries = [
        { name = "ns"; value = "192.168.1.1"; }
        { name = "webserver"; value = "192.168.1.1"; }
      ];
      primary_name = "ns.example.org";
      mail = "admin.example.org";
    in
      pkgs.writeText "root.zone" ''
        $TTL 3600
        . IN SOA ${primary_name}. ${mail}. ( 1 8h 2h 4w 1d )
        . IN NS ${primary_name}.
        ${lib.concatMapStringsSep "\n" (x: "${x.name} A ${x.value}") entries}
      '';
}
```

``` nix
{
  name = "example.org";
  file = {
    serial = 1;
    name_primary = "ns"; # default value - not required
    owner = "admin.example.org"; # default generated value - not required
    records = [
      { name = "ns"; value = "192.168.1.1"; }
      { name = "webserver"; value = "192.168.1.1"; }
    ];
  };
}
```
Note: this is pseudo code (aka i didn't run it)
