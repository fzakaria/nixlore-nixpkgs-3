From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Overlays
Date: Sat, 03 Jun 2017 09:53:57 +0000
Message-ID: <26321.rc119983693@nixpkgs.nixlore.dev>
In-Reply-To: <26321.patch.e407ddb09bba@nixpkgs.nixlore.dev>
References: <26321@nixpkgs.nixlore.dev> <26321.patch.e407ddb09bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26321#discussion_r119983693
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions.xml b/doc/functions.xml
> @@ -30,10 +30,17 @@
>      <para>
>        Example usages:
> 
> +      The listing below can be used to change existing attributes like `src` or `buildInputs`:

This is incorrect, the `pkg.override` function allow you to change the argument given to the package function. If you want to change the `src` or the `buildInputs` attributes, then you would have to use `overrideDerivation` function.
