From: "olafurpg" <olafurpg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: init at 0.3.2
Date: Tue, 18 Dec 2018 16:52:09 +0000
Message-ID: <51988.rc242618388@nixpkgs.nixlore.dev>
In-Reply-To: <51988.rc242399919@nixpkgs.nixlore.dev>
References: <51988@nixpkgs.nixlore.dev> <51988.rc242399919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51988#discussion_r242618388
X-GitHub-Login: olafurpg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/metals/default.nix b/pkgs/development/tools/metals/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://scalameta.org/metals/;
> +    license = licenses.asl20;
> +    description = "Language server for Scala";
> +    longDescription = ''
> +      This executable includes a minimal number of flags by default, and when
> +      using it, you will likely want to pass in additional flags such as:

It's not a big change in Metals to support regular cli argument `-Dmetals.client=emacs`. However, users should still be able to customize `-Xmx` and `-Xms` in my opinion.
