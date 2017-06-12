From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lifelines: init at unstable-2019-05-07
Date: Mon, 12 Jun 2017 22:00:50 +0000
Message-ID: <26537.rc121537932@nixpkgs.nixlore.dev>
In-Reply-To: <26537.rc121537863@nixpkgs.nixlore.dev>
References: <26537@nixpkgs.nixlore.dev> <26537.rc121537863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26537#discussion_r121537932
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lifelines/default.nix b/pkgs/applications/misc/lifelines/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://github.com/disassembler/lifelines";
> +    rev = "71f3fa98b8939bd2217d5d76f83b5e5c596ab4de";
> +    sha256 = "02rb15gwxv5c2kw86yib1wr9xhvly7h9fi604kwmsvl6yf3hbihy";
> +  };
> +
> +  buildInputs = [

`autoreconfHook` is probably more appropriate here; it'd add most of those tools to the build environment and obviate the need for specifying the `preConfigure` below.
