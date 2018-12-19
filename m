From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: init at 0.3.2
Date: Wed, 19 Dec 2018 17:47:22 +0000
Message-ID: <51988.rc243013529@nixpkgs.nixlore.dev>
In-Reply-To: <51988.rc242399919@nixpkgs.nixlore.dev>
References: <51988@nixpkgs.nixlore.dev> <51988.rc242399919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51988#discussion_r243013529
X-GitHub-Login: coreyoconnor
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

One mechanism is similar to @ceedubs referenced: Add a config param to the function that produces the derivation. When called using `callPackage` (as is the standard in nixpkgs) This can be overloaded in nixpkgs using the `override` function:

* https://nixos.org/nixpkgs/manual/index.html#sec-pkg-override
