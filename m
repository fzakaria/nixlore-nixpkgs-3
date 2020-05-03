From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-flash: init at 0.8.0
Date: Sun, 03 May 2020 16:38:47 +0000
Message-ID: <86221.rc419128048@nixpkgs.nixlore.dev>
In-Reply-To: <86221.rc419093656@nixpkgs.nixlore.dev>
References: <86221@nixpkgs.nixlore.dev> <86221.rc419093656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86221#discussion_r419128048
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-flash/default.nix b/pkgs/development/tools/rust/cargo-flash/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-flash";
> +  version = "0.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "probe-rs";
> +    repo = pname;
> +    rev = "v" + version;

IIRC I once got the feedback to do the swap the other way round, as string interpolation is supposed to be more expensive than string concatenation. Is that wrong? I'm eager to know any rational to promote either the one or the other style.
