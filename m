From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow mpv to use youtube-dl provided at runtime
Date: Fri, 22 May 2020 12:50:43 +0000
Message-ID: <88136.c632674653@nixpkgs.nixlore.dev>
In-Reply-To: <88136@nixpkgs.nixlore.dev>
References: <88136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88136#issuecomment-632674653
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One of the goals of Nix is determinism.

I'm up for determinism. But, due to the nature of the way wrappers are currently created in Nixpkgs, overriding a wrapper unfortunately requires rebuilding the whole package. With something like https://github.com/NixOS/nixpkgs/pull/85103, users will be able to easily override wrappers as the wrappers themselves will be a separate derivation that doesn't build anything.

There is a hacky option which I'm thinking of and I'm using this approach for other packages in my personal overlays, with which a user could override the wrapper of mpv without building, (not tested):

```nix
self: super:

{
  mpv-with-scripts = (super.mpv-with-scripts.override {
    scripts = [ ];
  }).overrideAttrs(oldAttrs: {
    postBuild = oldAttrs.postBuild + ''
      cp -L $out/bin/.mpv-wrapped_ $out/bin/.mpv-wrapped_.tmp
      sed 's,${self.youtube-dl},/path/to/my/updated/youtube-dl,g' $out/bin/.mpv-wrapped_.tmp
      mv -f $out/bin/.mpv-wrapped_.tmp $out/bin/.mpv-wrapped_
    '';
  });
}
```

But that's super ugly.
