From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Mon, 18 Feb 2019 14:24:29 +0000
Message-ID: <55998.rc257715271@nixpkgs.nixlore.dev>
In-Reply-To: <55998.patch.0e88d17fb1ec@nixpkgs.nixlore.dev>
References: <55998@nixpkgs.nixlore.dev> <55998.patch.0e88d17fb1ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55998#discussion_r257715271
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
> @@ -51,9 +51,12 @@ let
> [...]
> -  # reliably there.
> -  dubUnittests = if !stdenv.hostPlatform.isDarwin then
> +  #
> +  # Tests are disabled by default because they are impure.
> +  # They rely on state from servers on the Internet and though
> +  # should only be run manually once after changes to the package
> +  # were made.
> +  dubUnittests = if false then

Could we instead disable just those network tests? That would allow to remove fixed-output hack and prevent test results from being cached.
