From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-telegram: init at 0.4.0.post1
Date: Tue, 29 Jan 2019 22:01:48 +0000
Message-ID: <54893.rc252036270@nixpkgs.nixlore.dev>
In-Reply-To: <54893.patch.351256a9dfd2@nixpkgs.nixlore.dev>
References: <54893@nixpkgs.nixlore.dev> <54893.patch.351256a9dfd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54893#discussion_r252036270
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telethon/default.nix b/pkgs/development/python-modules/telethon/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    pyaes
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/LonamiWebs/Telethon;
> +    description = "Full-featured Telegram client library for Python 3";

=> `disabled = !isPy3k`
