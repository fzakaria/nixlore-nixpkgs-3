From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cross stdenv: let build package's build deps resolve to native packages
Date: Fri, 03 Feb 2017 07:21:52 +0000
Message-ID: <22387.rc99286659@nixpkgs.nixlore.dev>
In-Reply-To: <22387.rc99283470@nixpkgs.nixlore.dev>
References: <22387@nixpkgs.nixlore.dev> <22387.rc99283470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22387#discussion_r99286659
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -105,14 +105,15 @@
>        This is the most important guiding principle behind cross-compilation with Nixpkgs, and will be called the <wordasword>sliding window principle</wordasword>.
>        In this manner, given the 3 platforms for one package, we can determine the three platforms for all its transitive dependencies.
>      </para>
> +    <para>
> +      Some examples will probably make this clearer.
> +      If a package is being built with a <literal>(build, host, target)</literal> platform triple of <literal>(foo, bar, bar)</literal>, then its build-time dependencies would have a triple of <literal>(foo, foo, bar)</literal>, and <emphasis>those packages'</emphasis> build-time dependencies would have triple of <literal>(foo, foo, foo)</literal>.
> +      In other words, it should take two "rounds" of following build-time dependency edges before one reaches a fixed point where, by the sliding window principle, the platform triple no longer changes.
> +      Indeed, this indeed is happens with cross compilation, where only rounds of native dependencies starting with the second necessarily coincide with native packages.

Thanks!
