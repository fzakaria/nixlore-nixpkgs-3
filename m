From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gam: 7.43.04 -> 7.57.03
Date: Fri, 01 Jan 2027 14:28:29 +0000
Message-ID: <606632.rc5117061600@nixpkgs.nixlore.dev>
In-Reply-To: <606632.patch.88ae4be5dcb3@nixpkgs.nixlore.dev>
References: <606632@nixpkgs.nixlore.dev> <606632.patch.88ae4be5dcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606632#discussion_r5117061600
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
> @@ -5,36 +5,59 @@
> [...]
> +  # certificates, instead of the bundled ones.
> +  #
> +  # Default to the XDG directories instead of ~/.gam.
> +  postPatch = ''
> +    rm src/gam/cacerts.pem
> +    substituteInPlace src/gam/__init__.py \
> +      --replace-fail "import base64" $'import base64\nimport certifi' \
> +      --replace-fail "os.path.join(GM.Globals[GM.GAM_PATH], GC.FN_CACERTS_PEM)" "certifi.where()" \

I think it would be cleaner to do this in a patch.
