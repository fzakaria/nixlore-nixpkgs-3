From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: init at 5.3.3
Date: Sun, 23 Feb 2020 20:07:13 +0000
Message-ID: <75772.rc383034294@nixpkgs.nixlore.dev>
In-Reply-To: <75772.rc383028421@nixpkgs.nixlore.dev>
References: <75772@nixpkgs.nixlore.dev> <75772.rc383028421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75772#discussion_r383034294
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildInputs = [ go ];
> +
> +  preConfigure = ''
> +    export GOCACHE=$PWD/.cache
> +  '';
> +
> +  makeFlags = [
> +    "PREFIX=$$out"

Just tried it and it did not work without.
