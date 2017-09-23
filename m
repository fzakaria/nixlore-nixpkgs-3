From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slock: adds ability to add custom patches
Date: Sat, 23 Sep 2017 17:20:39 +0000
Message-ID: <29108.c331654098@nixpkgs.nixlore.dev>
In-Reply-To: <29108@nixpkgs.nixlore.dev>
References: <29108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29108#issuecomment-331654098
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sifmelcara These patches are created against different versions (tags and commits) and are user-submitted. So it's perhaps not possible to merge them automatically into the latest version.
The situation with `dwm` is similar, where you've got hundreds of patches (against different versions). Some of those patches won't work together.
So I'm against offering those patches. If a user of `slock`/`dwm`/… wants to use them, they can apply them manually.

Honestly I don't care *how* I'll patch it, as long as I'm able to patch it. My current `slock`-patching looks like this, but this won't work. So I'm overwriting the `src`…

```nix
nixpkgs.config.packageOverrides = pkgs: {
    slock = pkgs.slock.overrideAttrs(oldAttrs: rec {
        patches = [ /etc/nixos/patches/slock-dpms-20170923-fa11589.diff ];
    });
};
```
