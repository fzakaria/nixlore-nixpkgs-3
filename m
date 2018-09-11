From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Tue, 11 Sep 2018 20:00:56 +0000
Message-ID: <46534.rc216802462@nixpkgs.nixlore.dev>
In-Reply-To: <46534.rc216771995@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev> <46534.rc216771995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#discussion_r216802462
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -22,16 +20,35 @@ let
> [...]
> -    buildPhase = ''
> -      make mrproper headers_check SHELL=bash
> +    hardeningDisable = lib.optional stdenvNoCC.buildPlatform.isDarwin "format";
> +
> +    makeFlags = [
> +      "SHELL=bash"
> +      # Avoid use of runtime build->host compilers for checks
> +      "cc-version:=9999"

Well... it's arguably not a bug. I checked and this version is just used to work around bugs in old GCCs; I assume/hope newer GCCs are given better testing so hopefully it won't a happen again. But we could generate the actual version number thing just as a precaution.

Then again, upstream could provide the right hook in the configure script so faking this number wouldn't be downstream's burden.
