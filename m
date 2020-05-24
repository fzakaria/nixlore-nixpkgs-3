From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Sun, 24 May 2020 17:30:22 +0000
Message-ID: <82342.rc429658096@nixpkgs.nixlore.dev>
In-Reply-To: <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev> <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#discussion_r429658096
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -354,9 +354,21 @@ php.override {
> [...]
> +     Packages built using <literal>buildRustPackage</literal> now use the <literal>release</literal>
> +     mode for the <literal>checkPhase</literal> by default.
> +    </para>
> +    <para>
> +     Please note that <literal>rust</literal>-packages utilizing a custom build/install-procedure
> +     (e.g. by using a <filename>Makefile</filename>) or test-suites that rely on the
> +     structure in the <filename>target/</filename>-directory may break because of that.
> +     For further information, please read the rust-section in the nixpkgs manual.

I don't see why `rust` needs to be a literal, rather than just using "Rust".
```suggestion
     Please note that Rust packages utilizing a custom build/install procedure
     (e.g. by using a <filename>Makefile</filename>) or test suites that rely on the
     structure of the <filename>target/</filename> directory may break due to those assumptions.
     For further information, please read the Rust section in the Nixpkgs manual.
```
