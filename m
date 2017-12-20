From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation is misleading w.r.t. `propagatedBuildInputs`
Date: Wed, 20 Dec 2017 07:22:42 +0000
Message-ID: <13686.c352985520@nixpkgs.nixlore.dev>
In-Reply-To: <13686@nixpkgs.nixlore.dev>
References: <13686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13686#issuecomment-352985520
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation is also inconsistent. For python packages, it mentions a simple rule for [handling dependencies](https://nixos.org/nixpkgs/manual/#handling-dependencies):

>" If something is exclusively a build-time dependency, then the dependency should be included as a buildInput, but if it is (also) a runtime dependency, then it should be added to propagatedBuildInputs. 


But the description of the [attributes](https://nixos.org/nixpkgs/manual/#ssec-stdenv-attributes) tells me a different story:

> **buildInputs**
>
>A list of dependencies used by the new derivation at run-time.
>...
>
> **propagatedNativeBuildInputs**
>
>... dependencies listed here are added to the nativeBuildInputs of any package that uses this package as a dependency. So if package Y has propagatedNativeBuildInputs = [X], and package Z has nativeBuildInputs = [Y], then package X will appear in Z’s build environment automatically. 
>
>**propagatedBuildInputs**
>
>Like buildInputs, but propagated just like propagatedNativeBuildInputs. This inherits buildInputs's flaws of clobbering native executables when cross-compiling and being confusing for static linking.

I 'd be happy to rewrite relevant parts of the documentation, but I need to be *deconfused* first.
