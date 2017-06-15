From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] guetzli: init at 1.0.1
Date: Thu, 15 Jun 2017 13:05:17 +0000
Message-ID: <26595.rc122197141@nixpkgs.nixlore.dev>
In-Reply-To: <26595.patch.089e80a5405a@nixpkgs.nixlore.dev>
References: <26595@nixpkgs.nixlore.dev> <26595.patch.089e80a5405a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26595#discussion_r122197141
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/guetzli/default.nix b/pkgs/applications/graphics/guetzli/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  name = "guetzli-1.0.1";
> +  src = fetchgit {
> +    url = "https://github.com/google/guetzli.git";
> +    rev = "a0f47a297f802630f937a3091964838eaf3b87d8";
> +    sha256 = "1wy9wfvyradp0aigfv8yijvj0dgb5kpq2yf2xki15f605jc1r5dm";
> +    fetchSubmodules = true;
> +  };
> +  buildInputs = [ libpng pkgconfig ];

`pkgconfig` is a `nativeBuildInput`.
