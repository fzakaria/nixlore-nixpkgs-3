From: "earldouglas" <earldouglas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX Error: File `lmodern.sty' not found.
Date: Thu, 30 Apr 2015 05:37:01 +0000
Message-ID: <5822.c97667505@nixpkgs.nixlore.dev>
In-Reply-To: <5822@nixpkgs.nixlore.dev>
References: <5822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5822#issuecomment-97667505
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://nixos.org/wiki/TexLive_HOWTO#..._using_.2Fetc.2Fnixos.2Fconfiguration.nix

This worked for me by adding `lmodern` to `texLiveAggregationFun`:

_/etc/nixos/configuration.nix:_

```
  # ...
  environment.systemPackages = with pkgs; [
    # ...
    (texLiveAggregationFun { paths = [ texLive texLiveExtra texLiveBeamer lmodern ]; })
  ];
```
