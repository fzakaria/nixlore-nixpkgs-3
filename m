From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamPlay Compatibility Tools: Proton-GE, Boxtron, Roberta, Luxtorpeda
Date: Sun, 27 Mar 2022 14:11:57 +0000
Message-ID: <73323.c1079939987@nixpkgs.nixlore.dev>
In-Reply-To: <73323@nixpkgs.nixlore.dev>
References: <73323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73323#issuecomment-1079939987
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there,
As i was searching a solution for me to have proton-ge available on my machine i stumbled over this issue.
The solution @benneti presented looked quite strait forward for me, nevertheless i am still learning a lot of stuff how to handle things in nix.

So i did just create  a derivation without the `sources.toml` which looks basically like this

```
{ stdenv, lib, fetchurl }:

stdenv.mkDerivation rec {
  pname = "proton-ge-custom";
  version = "GE-Proton7-10";

  src = fetchurl {
    url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${version}/${version}.tar.gz";
    sha256 = "rpvWeYq7IZNcpg0VQTDpT3nX79YvK8MemO8dIj0j9UQ=";
  };

  buildCommand = ''
    mkdir -p $out
    tar -C $out --strip=1 -x -f $src
  '';
}
```

Then I set `STEAM_EXTRA_COMPAT_TOOLS_PATHS` as environment variable like this in my chase with HomeManager
```
  home.sessionVariables = {
    STEAM_EXTRA_COMPAT_TOOLS_PATHS = "${pkgs.proton-ge-custom}";
  };
```

After relogin to have the variables applied,  go to steam settings and the custom runtime is visible in the dropdown.
I have atm just tested to start a random game which i know should work (Rocket League in that case), and i could not see any issues.
 
As i am grabbing a prebuild version in the derivation _(compiling proton-ge-custom looks quite complicated, got it running to apply patches at some point, but some the patches thrown errors and also newer versions try to use docker or podman for some steps, which i did not yet solved, but archlinuxs aur packages has some patches to disable that, but something for later)_, and which does not look very desired for me as the source code is available.
I dont think that this state should go to any repository, but maybe its helping someone.
