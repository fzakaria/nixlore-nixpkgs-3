From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-telegram: init at 0.4.0.post1
Date: Tue, 29 Jan 2019 21:58:55 +0000
Message-ID: <54893.rc252035293@nixpkgs.nixlore.dev>
In-Reply-To: <54893.patch.7993fa60b8ff@nixpkgs.nixlore.dev>
References: <54893@nixpkgs.nixlore.dev> <54893.patch.7993fa60b8ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54893#discussion_r252035293
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mautrix-appservice/default.nix b/pkgs/development/python-modules/mautrix-appservice/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    future-fstrings
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/tulir/mautrix-appservice-python;
> +    description = "A Python 3 asyncio-based Matrix application service framework";

=> `disabled = !isPy3k`
