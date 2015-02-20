From: "acertain" <acertain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asound.conf configurability (problem with sound on Dell XPS 13)
Date: Fri, 20 Feb 2015 20:04:21 +0000
Message-ID: <5755.c75309418@nixpkgs.nixlore.dev>
In-Reply-To: <5755@nixpkgs.nixlore.dev>
References: <5755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5755#issuecomment-75309418
X-GitHub-Login: acertain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `sound.extraConfig` (at least) with pulseaudio enabled will error with
```
duplicate entry asound.conf -> /nix/store/pxkb4wldsmiwfdkjgdj530h74ls630rl-asound.conf
mismatched duplicate entry /nix/store/f6l3n995rll3cv70kr09hgmzan8wd97z-asound.conf <-> /nix/store/pxkb4wldsmiwfdkjgdj530h74ls630rl-asound.conf
```
Disabling pulseaudio works as a workaround.

`/nix/store/f6l3n995rll3cv70kr09hgmzan8wd97z-asound.conf` is from `sound.extraConfig`
`/nix/store/f6l3n995rll3cv70kr09hgmzan8wd97z-asound.conf` is from pulseaudio
