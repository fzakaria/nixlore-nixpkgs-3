From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Overlays
Date: Sat, 03 Jun 2017 09:58:47 +0000
Message-ID: <26321.rc119983757@nixpkgs.nixlore.dev>
In-Reply-To: <26321.patch.e407ddb09bba@nixpkgs.nixlore.dev>
References: <26321@nixpkgs.nixlore.dev> <26321.patch.e407ddb09bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26321#discussion_r119983757
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions.xml b/doc/functions.xml
> @@ -30,10 +30,17 @@
> [...]
> +      The listing below is similar to the one above but applies to all pkgs in nixpkgs. It can be used to extend pkgs with new ones or alter exiting ones. Since there is `self` and `super` one can update a library package and add a program which uses it at the same time.
> +
>        <programlisting>import pkgs.path { overlays = [ (self: super: {
>      foo = super.foo.override { barSupport = true ; };
>    })]};</programlisting>
> +
> +
> +      This third example shows how to modify an input dependency.

If you want to provide a description for each example, I would recommend to avoid using "the listing", "this ... example" as they are redundant.

I would suggest to reverse the statement the following way:
```
An override can be used to change a package, only for giving it as input of another, instead of applying the modification globally.
```
