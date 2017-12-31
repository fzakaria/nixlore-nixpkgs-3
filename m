From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 31 Dec 2017 01:27:52 +0000
Message-ID: <26805.rc159132223@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc159116104@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc159116104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159132223
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -179,68 +179,285 @@ genericBuild
> [...]
> +    As a general programming principle, dependencies are always <emphasis>specified</emphasis> as interfaces, not concrete implementation.
> +  </para></footnote>
> +  But even if one is not cross compiling, the platforms imply whether or not the dependency is needed at run-time or build-time, a concept that makes perfect sense outside of cross compilation.
> +  For now, the run-time/build-time distinction is just a hint for mental clarity, but in the future it perhaps could be enforced.
> +</para>
> +<para>
> +  The extension of <envar>PATH</envar> with dependencies, alluded to above, proceeds according to the relative platforms alone.
> +  The process is carried only for dependencies whose host platform matches the new derivation's build platform–i.e. which runs on the directory where the new derivation will be built.

Fixed!
