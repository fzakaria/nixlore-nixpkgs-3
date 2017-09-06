From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Wed, 06 Sep 2017 03:51:57 +0000
Message-ID: <26805.rc137165996@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc137152292@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc137152292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r137165996
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -179,68 +179,252 @@ genericBuild
> [...]
> +         But since these packages are only guaranteed to be able to run then, they shouldn't persist as run-time dependencies.
> +         This isn't currently enforced, but could be in the future.
> +       </para>
> +     </listitem>
>    </varlistentry>
> 
> -</variablelist>
> +  <varlistentry>

I wish we didn't, but for compilers that build their own standard library we do. If you look at gcc, I use all three kinds of build dependencies. For GHC I expect to additionally use the `depsTargetTarget` and, eventually if cross compilers support compilers plugins, `depsHostHost` too---all 6 in total. For non-Canadian crosses, yes some of these collapse, but they collapse in different ways depending on which platforms coincide. Were we to support Canadian crosses, they would all be simultaneously unique.

In a glorious future where every compiler is multi-target and standard libraries and runtimes are built just like normal dependencies, I'll be happy to rip all this away. Also, for the vast majority of packages, `buildInputs` and `nativeBuildInputs` are all that's needed---just like today.

I plan on adding a warning to the documentation saying all the new dependencies are unstable, in addition to the `__`-prefixes I already added.
