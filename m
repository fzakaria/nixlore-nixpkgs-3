From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Mon, 01 Feb 2021 14:21:00 +0000
Message-ID: <88767.c770892289@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#issuecomment-770892289
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/master...archseer:librem

I updated phoc and phosh, but I've been having problems packaging squeekboard. Squeekboard uses cargo through it's meson build, and Cargo.toml is now generated during build time. If I follow correctly, @masipcat's definition used the rust builder to fetch the dependencies, then proceed with the meson build. That now fails because `Cargo.toml` is no longer present, instead there's `Cargo.toml.in` and `Cargo.deps`. I've been trying to do `cat Cargo.toml.in Cargo.deps > Cargo.toml` as a workaround inside the postUnpack phase, but that gets called after the vendoring hook so it doesn't quite work...

Librem also maintains their own [gnome-settings-daemon fork](https://source.puri.sm/Librem5/debs/gnome-settings-daemon) that we'd need to package (it adds some options and drops a few dependencies?). As an aside, it has been a total pain to cross-compile things because the total graph ended up being almost 3k packages. gnome-settings-daemon pulls in a bunch of applications which pull in [codecs that haven't been updated since 2002](https://liba52.sourceforge.io/) that need patches to properly cross-compile.
