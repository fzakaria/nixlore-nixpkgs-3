From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 14 Jan 2017 20:55:18 +0000
Message-ID: <21243.rc96124417@nixpkgs.nixlore.dev>
In-Reply-To: <21243.rc96124153@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.rc96124153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96124417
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

It would be nice to refer to the above example, both here and in the section about `super`. E.g. write `For example, all the dependencies of `bar` in the example above come from `self`, as well as the overridden dependencies used in the `foo` override.`
(This would be even better if the override expression for `foo` is filled out with concrete packages you can refer to.)

You can do a similar thing in the section about `super`.
