From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grip: 4.3.2 -> 4.4.0, patch to handle front matter
Date: Fri, 23 Feb 2018 07:31:49 +0000
Message-ID: <35345.rc170182382@nixpkgs.nixlore.dev>
In-Reply-To: <35345.patch.dd3e8c6c1784@nixpkgs.nixlore.dev>
References: <35345@nixpkgs.nixlore.dev> <35345.patch.dd3e8c6c1784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35345#discussion_r170182382
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grip/default.nix b/pkgs/development/python-modules/grip/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    # Render "front matter", used in our RFC template and elsewhere
> +    (fetchpatch {
> +      url = https://github.com/joeyespo/grip/pull/249.patch;
> +      sha256 = "07za5iymfv647dfrvi6hhj54a96hgjyarys51zbi08c51shqyzpg";
> +    })
> +  ];
> +
> +  buildInputs = [ pytest responses ];

`checkInputs`
