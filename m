From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sun, 15 Jan 2017 14:39:53 +0000
Message-ID: <21243.rc96139293@nixpkgs.nixlore.dev>
In-Reply-To: <21243.rc96124098@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.rc96124098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96139293
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> [...]
> +arguments.</para>
> +
> +<programlisting>
> +self: super:
> +
> +{
> +  foo = super.foo.override { ... };
> +  bar = import ./pkgs/bar {

Looking at the current source code, you can already do that by using `super.callPackage`, which is already defined to take the dependencies from `self`.  I will update the example accordingly, and add additional overridden inputs, to highlight usage of `self` in opposition to `super`.
