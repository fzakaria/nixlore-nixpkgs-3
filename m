From: "adolfogc" <adolfogc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] qt57: add darwin support + add new modules
Date: Mon, 01 Aug 2016 09:54:58 +0000
Message-ID: <17328.c236538533@nixpkgs.nixlore.dev>
In-Reply-To: <17328@nixpkgs.nixlore.dev>
References: <17328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17328#issuecomment-236538533
X-GitHub-Login: adolfogc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Please see [this discussion](https://github.com/NixOS/nixpkgs/issues/4855). Should we rename nativeBuildInputs to buildInputs?

> **buildInputs**
> A list of dependencies used by stdenv to set up the environment for the build. For each dependency dir, the directory dir/bin, if it exists, is added to the PATH environment variable. Other environment variables are also set up via a pluggable mechanism. For instance, if buildInputs contains Perl, then the lib/site_perl subdirectory of each input is added to the PERL5LIB environment variable. See Section 3.6, “Package setup hooks” for details.
> **propagatedBuildInputs**
> Like buildInputs, but these dependencies are propagated: that is, the dependencies listed here are added to the buildInputs of any package that uses this package as a dependency. So if package Y has propagatedBuildInputs = [X], and package Z has buildInputs = [Y], then package X will appear in Z’s build environment automatically.

Taken from: [https://nixos.org/nixpkgs/manual/#ssec-stdenv-attributes](https://nixos.org/nixpkgs/manual/#ssec-stdenv-attributes)

What I understand from reading the above is that _propagatedBuildInputs_ is used to specify the packages retained as runtime dependencies.
