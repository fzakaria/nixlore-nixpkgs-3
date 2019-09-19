From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 12:30:30 +0000
Message-ID: <69088.rc326146518@nixpkgs.nixlore.dev>
In-Reply-To: <69088.rc326128224@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev> <69088.rc326128224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#discussion_r326146518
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

Hmm, yes ... it needs to use a C++ rather than a C compiler. Any hints on how else to persuade it to do so?
