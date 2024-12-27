From: "xinyifly" <xinyifly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cbatticon has no icon
Date: Fri, 27 Dec 2024 02:31:51 +0000
Message-ID: <21731.c2563249134@nixpkgs.nixlore.dev>
In-Reply-To: <21731@nixpkgs.nixlore.dev>
References: <21731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21731#issuecomment-2563249134
X-GitHub-Login: xinyifly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people still want this icon, this is an overlay that fixed it in my riverwm + waybar thanks to @ItsZariep 's fork added Ayatana AppIndicator support:

```nix
{
  nixpkgs.overlays = [
    (final: prev: {
      cbatticon = prev.cbatticon.overrideAttrs (super: {
        src = prev.fetchFromGitHub {
          owner = "ItsZariep";
          repo = super.pname;
          rev = "b27965cb1ce4b80f23d26f87c08f7823ffb50f30";
          sha256 = "sha256-eI2m8774YkLOstgMl2XQDC6bOZDAlorHfZ8U4dCIRQQ=";
        };
        buildInputs = super.buildInputs ++ [ pkgs.libayatana-appindicator ];
      });
    })
  ];
}
```
