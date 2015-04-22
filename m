From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make buildLocalCabal available in haskell-ng
Date: Wed, 22 Apr 2015 15:50:05 +0000
Message-ID: <7512.c95243807@nixpkgs.nixlore.dev>
In-Reply-To: <7512@nixpkgs.nixlore.dev>
References: <7512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7512#issuecomment-95243807
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I confused myself too. I thought that it didn't work while it actually works. Below is the scenario.

Let's say I have a little project with this structure:
- foo
  - Main.hs
  - foo.cabal

Let's assume that this works, and `cabal build` produces an executable `foo`. Now, to deploy this little project as a service:
- In the shell: `cabal2nix foo > foo/default.nix`
- In `/etc/nixos/configuration.nix`:

```
foo = pkgs.haskellngPackages.callPackage /path/to/foo/default.nix {};
systemd.service.foo.execStart = "${foo}/bin/foo"; # or something similar
```

For some reason I was under the impression that the `callPackage` didn't work, that it wanted me to pass all of foo's dependencies instead of an empty set. Apparently I made some other mistake. Everything is fine now. Thanks for staying with me @peti :)
