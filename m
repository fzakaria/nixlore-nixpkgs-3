From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust platform: cross-compilation correct libs for build platform linking
Date: Mon, 23 Nov 2026 23:55:07 +0000
Message-ID: <592304.rc4673637200@nixpkgs.nixlore.dev>
In-Reply-To: <592304.patch.f651db53c884@nixpkgs.nixlore.dev>
References: <592304@nixpkgs.nixlore.dev> <592304.patch.f651db53c884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592304#discussion_r4673637200
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123235507.0U8gsMrNv_rv55UgmPtYSYOyVEso-MATHNF78zr5zsg@z>

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -302,6 +302,26 @@ where they are known to differ. But there are ways to customize the argument:
> [...]
> +
> +```nix
> +rustPlatform.buildRustPackage {
> +  # ...
> +  depsBuildBuild = [ pkg-config ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    buildPackages.sqlite

Is it necessary to specify buildPackages here? Does the splicing not handle it automatically?
