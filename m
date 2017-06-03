From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Overlays
Date: Sat, 03 Jun 2017 09:54:49 +0000
Message-ID: <26321.rc119983706@nixpkgs.nixlore.dev>
In-Reply-To: <26321.patch.e407ddb09bba@nixpkgs.nixlore.dev>
References: <26321@nixpkgs.nixlore.dev> <26321.patch.e407ddb09bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26321#discussion_r119983706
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
>        <programlisting>pkgs.foo.override { arg1 = val1; arg2 = val2; ... }</programlisting>
> +
> +      The listing below is similar to the one above but applies to all pkgs in nixpkgs. It can be used to extend pkgs with new ones or alter exiting ones. Since there is `self` and `super` one can update a library package and add a program which uses it at the same time.

This paragraph does not distinguish clearly what `self` and `super` are, and how they help in doing what is suggested.
