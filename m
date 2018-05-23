From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to replace musl used as GCC as libc by overlay
Date: Wed, 23 May 2018 18:39:51 +0000
Message-ID: <40779.c391454346@nixpkgs.nixlore.dev>
In-Reply-To: <40779@nixpkgs.nixlore.dev>
References: <40779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40779#issuecomment-391454346
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should try overriding "muslCross" instead.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L9151-L9153

We should be using an override there, I think.
```
(import <nixpkgs> {
  crossSystem = (import <nixpkgs/lib>).systems.examples.musl64;
  overlays = [(self: super: {
    muslCross = self.muslCross.override {
      name = "musl";
      src = builtins.fetchGit {
        url = "git://git.musl-libc.org/musl/";
        ref = "v1.1.18";
      };
      dontDisableStatic = true;
    };
  })];
}).pkgs
```
Related to issue #39840.
