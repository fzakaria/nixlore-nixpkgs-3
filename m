From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 13:26:02 +0000
Message-ID: <69088.rc326172317@nixpkgs.nixlore.dev>
In-Reply-To: <69088.rc326128224@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev> <69088.rc326128224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#discussion_r326172317
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webmacs/default.nix b/pkgs/applications/networking/browsers/webmacs/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    homepage = https://webmacs.readthedocs.io/en/latest/;
> +    changelog = https://github.com/parkouss/webmacs/blob/master/CHANGELOG.md;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ jacg ];
> +    platforms = platforms.all;
> +  };
> +
> +  preBuild = "CC=g++";

Let me poke around a bit to try to understand why it's using `$CC` rather than `$CXX`, but if I don't learn anything in a reasonably short amount of time, then I'll leave it as is. In the meantime I'll push all the other changes you requested.
