From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: init at 0.3.2
Date: Tue, 18 Dec 2018 16:27:18 +0000
Message-ID: <51988.rc242607923@nixpkgs.nixlore.dev>
In-Reply-To: <51988.rc242399919@nixpkgs.nixlore.dev>
References: <51988@nixpkgs.nixlore.dev> <51988.rc242399919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51988#discussion_r242607923
X-GitHub-Login: ceedubs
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

One possible approach is to do something like this: https://github.com/ceedubs/dotfiles/blob/282be59488af7b2a53eb69f6494bda75c870edef/metals/default.nix#L33

But this means that if someone wants to specify different java flags (ex: for emacs defaults), they have to change what they pass into the nix derivation as opposed to just changing a runtime flag that they pass to `metals`.

Ultimately I guess that what makes this kind of awkward is the positional nature of arguments passed into `java` (first flags then class name then `main` arguments).
