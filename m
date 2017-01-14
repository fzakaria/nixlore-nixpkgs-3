From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 14 Jan 2017 20:41:26 +0000
Message-ID: <21243.rc96124098@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96124098
X-GitHub-Login: aneeshusa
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

In the past when I've noodled around with overlay-type systems in my nixpkgs configuration, I have written custom `callPackage` functions that use the appropriate package set (here, `self`). I think this would be nicer to use and more closely parallel existing package creation. E.g. you would only need to write:
```
{
  bar = self.callPackage ./pkgs/bar {};
}
```
instead of listing all the dependencies for explicit inheritance.
