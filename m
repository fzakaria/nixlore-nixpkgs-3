From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using upstream desktop session files
Date: Sat, 12 Jan 2019 03:33:12 +0000
Message-ID: <39871.c453715901@nixpkgs.nixlore.dev>
In-Reply-To: <39871@nixpkgs.nixlore.dev>
References: <39871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39871#issuecomment-453715901
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might be cleaner, as the it's a bit closer to where it's being used?

I am not a fan of that, since it moves the responsibility for listing the sessions in the package from packager to user. It might be useful as a filter when package contains more sessions but I think that is a rare use case and would be more of a nuisance most of the time.

> Though it should be possible to do some sanity checking in `mkDesktops` too I think (as that's done at build time).

While technically feasible, I do not think it is a good idea since it mixes two different concerns: [making session files available](https://github.com/NixOS/nixpkgs/blob/73625f25223b47af03a372acaa2b8044b118ad3f/nixos/modules/services/x11/display-managers/default.nix#L174-L206) and [choosing a default session file](https://github.com/NixOS/nixpkgs/blob/73625f25223b47af03a372acaa2b8044b118ad3f/nixos/modules/services/x11/desktop-managers/default.nix#L88-L106).

> Passing session names through extraSessionsFilePackages also makes it clear that this is required when adding new extraSessionsFilePackages.

Yeah, I think this should be validated in the [module](https://github.com/NixOS/nixpkgs/blob/73625f25223b47af03a372acaa2b8044b118ad3f/nixos/modules/services/x11/display-managers/default.nix#L267). Perhaps something like

```nix
types.listOf (types.package // {
  name = "session-package";
  check = a: types.package.check a && a ? passthru.providedSessions;
})
```

> Furthermore it will be easier for users to add an package to extraSessionsFilePackages in configuration.nix without having to modify the package itself.

I think this really should be packager’s responsibility. Since the session files are a new mechanism there should not be any breakage.
