From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start X11
Date: Sat, 08 Nov 2014 19:37:43 +0000
Message-ID: <4831.c62273905@nixpkgs.nixlore.dev>
In-Reply-To: <4831@nixpkgs.nixlore.dev>
References: <4831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4831#issuecomment-62273905
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the origin. The problem was in a `slim` pkg.
The problem was in 
`theme = pkgs.slimThemes.nixosSlim;`
After I've rollbacked to 

```
theme = pkgs.fetchurl {
      url = https://github.com/jagajaga/nixos-slim-theme/archive/1.1.tar.gz;
      sha256 = "66c3020a6716130a20c3898567339b990fbd7888a3b7bbcb688f6544d1c05c31";
};
```

Evrything goes well. Seems to be a problem in https://github.com/NixOS/nixpkgs/blob/d3c7ecb2fde917e0f5400ecf235abaab51bef25d/pkgs/applications/display-managers/slim/themes.nix
