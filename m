From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Mon, 10 Jan 2022 17:19:30 +0000
Message-ID: <34084.c1009149889@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-1009149889
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Obviously, the original version of the program should be respected. So I want to be able to switch between the version with and without the above 6 lines. I have tried declaring new boolean option `newSession` in `chrome-remote-desktop.nix` and use `lib.optionalString (!config.services.xserver.chrome-remote-desktop.newSession)` but it failed. What is the standard way to implement this?

You would have `default.nix` accept `enableNewSession ? false` argument and then have the NixOS module use `pkgs.chrome-romete-desktop.override { enableNewSession = cfg.newSession; }`.

> 2\. Based on my gist, Is it enough to add the package to Nixpkgs or do I need to improve the code?

I still see many issues with the code but those are best hashed out in PR review.

> 3\. If it is enough, then where would you recommend to put them?

I would use `pkgs/applications/networking/remote` for the package and maybe `nixos/modules/services/networking` for the module. But  `nixos/modules/programs` would probably also work. Categorization is hard.
