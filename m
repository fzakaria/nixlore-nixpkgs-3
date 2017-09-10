From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_39.stdenv cannot find libstdc++
Date: Sun, 10 Sep 2017 20:23:18 +0000
Message-ID: <29204.c328369302@nixpkgs.nixlore.dev>
In-Reply-To: <29204@nixpkgs.nixlore.dev>
References: <29204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29204#issuecomment-328369302
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see now---I should have noticed when reviewing that. While we're at it, maybe we should inject it in cc-wrapper instead of stdenv? This mirrors `libcxxClang` and keeps `stdenvNoCC` slimmer.
