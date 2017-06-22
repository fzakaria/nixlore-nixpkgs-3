From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Thu, 22 Jun 2017 17:04:44 +0000
Message-ID: <26668.rc123567771@nixpkgs.nixlore.dev>
In-Reply-To: <26668.rc123561998@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev> <26668.rc123561998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#discussion_r123567771
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -26,7 +26,7 @@ pkgs.stdenv.mkDerivation {
>        extraHeader = ''xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" '';
>      in ''
>        {
> -        pandoc '${inputFile}' -w docbook ${lib.optionalString useChapters "--chapters"} \
> +        pandoc '${inputFile}' -w docbook ${lib.optionalString useChapters "--top-level-division=chapter"} \

I got a warning that `--chapters` was deprecated in favor of `--top-level-division=chapter`.
