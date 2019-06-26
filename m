From: "OpenSourceAnarchist" <OpenSourceAnarchist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Wed, 26 Jun 2019 16:22:12 +0000
Message-ID: <63708.c505946858@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-505946858
X-GitHub-Login: OpenSourceAnarchist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth That is quite a dirty way of doing it :) I might try a test config with that later...

@vcunat I'm talking about something like [this](https://github.com/InBetweenNames/gentooLTO/blob/master/sys-config/ltoize/files/package.cflags/ltoworkarounds.conf) specifically, and in general, all of [these](https://github.com/InBetweenNames/gentooLTO/tree/master/sys-config/ltoize/files) files/workarounds used by GentooLTO. Having overlays like this becomes extremely difficult to maintain in Nix (basically a separate overlay for every package with a different stdenv with workarounds for each of these).

If you're up for a radical suggestion, allow users to specify a global (and per-package if desired) list of C/CXX/LDFLAGS along with successive lists of FLAGS if the previous one fails. This is something that GentooLTO does not do that would make such a project _so much easier_ to declare in one file.

Essentially, **if** `-march=skylake -O3 -flto` fails to compile/pass tests, **then** try again with `-march=skylake -O3 -flto -ffat-lto-objects`, **then** `-march=skylake -O3 -fno-lto`, **then** `-march=skylake -O2 -fno-lto` and so on. Literally solves 95% of the issues with local builds and aggressive optimizations. The rest can be written per-package (though some packages have their own optimizations in the build phase which could cause trouble with this method... just a suggestion!).

Edit: This is obviously impure and would need to be explicitly enabled by willing users, just like how `-march=native` is currently handled by a stdenv adapter.
