From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: don't add HOSTCC to PATH during build
Date: Mon, 12 Feb 2018 17:34:24 +0000
Message-ID: <34882.c364999674@nixpkgs.nixlore.dev>
In-Reply-To: <34882@nixpkgs.nixlore.dev>
References: <34882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34882#issuecomment-364999674
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314: the problem is with overridability.  We have `stdenv` parameter to `buildLinux` that allows you to override it and it's specifically documented for that purpose.  I used that to override gcc version (for final executables), but the compiler for "helper" executables shadowed it (silently).

Why doesn't it exist?  For me it resolves to working gcc for non-cross build (i.e. "native", right?), and I thought it's the correct version for cross builds also.
