From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Wed, 06 Sep 2017 01:18:20 +0000
Message-ID: <26805.rc137152292@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.edfe42f3bab5@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.edfe42f3bab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r137152292
X-GitHub-Login: dezgeg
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

Honest question: How are mere mortals supposed to make any sense of this? Why is all this needed?

In e.g. Buildroot, all that's needed is:
````
KMOD_DEPENDENCIES += zlib
````
and:
````
SDL_DEPENDENCIES += host-automake host-autoconf host-libtool
````

Nothing else. In the current cross build system the equivalents are `buildInputs` and `nativeBuildInputs`. Somehow now we need an absurd amount of new ones?
