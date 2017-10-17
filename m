From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Tue, 17 Oct 2017 16:18:14 +0000
Message-ID: <30434.c337285130@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-337285130
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin The problem is that my patch is strongly a hack: it breaks Bazel environment isolation (which is a bad thing really but we want it since we have our own!) and breaks its checksums to achieve network isolation.

All other changes are our usual Nix package building business like `s,/bin/sh,${stdenv.shell}/bin/sh,g` :D
