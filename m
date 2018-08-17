From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Assorted darwin/macOS fixes
Date: Fri, 17 Aug 2018 19:02:30 +0000
Message-ID: <45183.rc211005293@nixpkgs.nixlore.dev>
In-Reply-To: <45183.rc210991945@nixpkgs.nixlore.dev>
References: <45183@nixpkgs.nixlore.dev> <45183.rc210991945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45183#discussion_r211005293
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/v8/default.nix b/pkgs/development/libraries/v8/default.nix
> @@ -124,13 +124,7 @@ stdenv.mkDerivation rec {
>  
>    # Patch based off of:
>    # https://github.com/cowboyd/libv8/tree/v5.1.281.67.0/patches
> -  patches = lib.optional (!doCheck) ./libv8-5.4.232.patch
> -  ++ stdenv.lib.optionals stdenv.isDarwin [ ./no-xcode.patch ];

Yeah, my thinking here is less patches, less maintenence. In chromium-based things like v8 & node, xcode is used but only for picking up the sdk version, I think. Ideally we wouldn't need it at all but that's kind of upstream's problem.
