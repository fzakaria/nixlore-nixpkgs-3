From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `optipng`: Segmentation Fault in master
Date: Thu, 10 Aug 2017 15:31:05 +0000
Message-ID: <28106.c321587027@nixpkgs.nixlore.dev>
In-Reply-To: <28106@nixpkgs.nixlore.dev>
References: <28106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28106#issuecomment-321587027
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny So some packages use the C compiler instead of linker directly to link. Nixpkgs's cc-wrapper is aware of this, for example, with separate `NIX_CFLAGS_LINK` and `NIX_LDFLAGS` environment variables.

Classic make builtin rules however only have `CC`, `CFLAGS`, `LD`, and `LDFLAGS`, so then either in a configure script or make itself they seem to *default* `LD` to `CC`, but manually specifying `LD` breaks this. Manually specifying `LD=$CC`, however, avoids that pitfall, and, unlike `unset LD`, will also work for cross compilation.
