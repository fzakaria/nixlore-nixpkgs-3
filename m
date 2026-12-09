From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Wed, 09 Dec 2026 09:39:10 +0000
Message-ID: <513841.rc4854445722@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3708067588@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3708067588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r4854445722
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209093910.HxlIyz3pIZw69q3BoufO1qWbOaCFUcoDzgWMisD8aG4@z>

> diff --git a/pkgs/by-name/xr/xrt/package.nix b/pkgs/by-name/xr/xrt/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    repo = "XRT";
> +    tag = finalAttrs.version;
> +    fetchSubmodules = true;
> +    hash = "sha256-sujiSRZuIelhvUew7yeCfApAmp/Pf2+F38KO9cxI2HE=";
> +  };
> +
> +  postPatch =
> +    # Disable static aiebu utilities which require static glibc

No need anymore. aiebu tools are now built as regular dynamically-linked binaries (like Debian and Fedora do), so static glibc isn't required.
