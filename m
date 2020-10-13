From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmoji-black,openmoji-color: init at 12.0.0
Date: Tue, 13 Oct 2020 05:03:30 +0000
Message-ID: <70177.rc503668516@nixpkgs.nixlore.dev>
In-Reply-To: <70177.patch.12d2e28182a3@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev> <70177.patch.12d2e28182a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177#discussion_r503668516
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    scfbuild
> +  ];
> +
> +  buildPhase = ''
> +    # Bash reimplementation of helpers/export-svg-font.js

Upstream no longer has helpers/export-svg-font.js <https://github.com/hfg-gmuend/openmoji/tree/12.4.0/helpers>. Also, if possible, I recommend patching source instead of copying-pasting script contents. That is less brittle.

It looks like we are now supposed to run `npm run generate-font`: <https://github.com/hfg-gmuend/openmoji/tree/12.4.0/helpers#big-helpers>.
