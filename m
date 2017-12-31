From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 31 Dec 2017 01:28:37 +0000
Message-ID: <26805.rc159132228@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc159116734@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc159116734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159132228
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -179,68 +179,285 @@ genericBuild
> [...]
> +  But even if one is not cross compiling, the platforms imply whether or not the dependency is needed at run-time or build-time, a concept that makes perfect sense outside of cross compilation.
> +  For now, the run-time/build-time distinction is just a hint for mental clarity, but in the future it perhaps could be enforced.
> +</para>
> +<para>
> +  The extension of <envar>PATH</envar> with dependencies, alluded to above, proceeds according to the relative platforms alone.
> +  The process is carried only for dependencies whose host platform matches the new derivation's build platform–i.e. which runs on the directory where the new derivation will be built.
> +  <footnote><para>Currently, that means all dependencies are put on the <envar>PATH</envar> for native builds, but in the future to match cross that may not be the case—the platforms would be assumed to be unique for consistency between cross and native builds.</para></footnote>
> +  Of those, for each dependency <replaceable>dir</replaceable>, <filename><replaceable>dir</replaceable>/bin</filename>, if present, is added to the <envar>PATH</envar> environment variable.

Fixed! should actually be singular in what's now a fixed "for each...".
