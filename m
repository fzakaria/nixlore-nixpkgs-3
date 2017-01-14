From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 14 Jan 2017 20:44:23 +0000
Message-ID: <21243.rc96124153@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96124153
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> [...]
> +    inherit (self) stdenv fetchurl;
> +    inherit (self) ninja crawl dwarf-fortress;
> +  };
> +}
> +</programlisting>
> +
> +<para>The first argument, usualy named <varname>self</varname>, corresponds
> +to the final package set. You should use this set to inherit all the

AFAIK `self` shouldn't be used only for explicit literal `inherits` but to specify all dependencies, e.g. if I do
```
{
   boost = super.boost.override { python = self.python3; }
}
```
I would tweak the wording along the lines of `You should use this set for the dependencies of all packages specified in your overlay`.
