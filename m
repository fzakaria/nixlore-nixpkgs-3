From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam does not run on 18.03 and unstable
Date: Sat, 19 May 2018 16:09:19 +0000
Message-ID: <37187.c390414943@nixpkgs.nixlore.dev>
In-Reply-To: <37187@nixpkgs.nixlore.dev>
References: <37187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37187#issuecomment-390414943
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into a similar issue. I have steam installed from 17.09. Running steam in 18.03 gives:
```
steam
cp: cannot create regular file '/home/wchresta/.local/share/Steam/bootstrap.tar.xz': Permission denied
Running Steam on nixos 18.03.132268.5f16ba8fb0f 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
/home/wchresta/.local/share/Steam/steam.sh: line 755: /home/wchresta/.local/share/Steam/ubuntu12_32/steam: No such file or directory
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.131, NixOS, 18.03.132268.5f16ba8fb0f (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(wchresta): `""`
 - channels(root): `"nixos-18.03.132336.ef74cafd3e5, nixos-unstable-18.09pre140440.e86be6919ad"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`


And a reboot doesn't fix it ;)
