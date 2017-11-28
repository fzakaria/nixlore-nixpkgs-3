From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg-3.4: apply fix CVE CVE-2017-16840
Date: Tue, 28 Nov 2017 17:27:24 +0000
Message-ID: <32126.c347599200@nixpkgs.nixlore.dev>
In-Reply-To: <32126@nixpkgs.nixlore.dev>
References: <32126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32126#issuecomment-347599200
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `sha256` should be the same in both cases since the input file is really the same. It did compile in both cases for me locally.

The `ffmpegFull` version is using `fetchurl` since it doesn't really use the "standard" patches approach so I thought that might be suited there. The `name` attribute is a left-over from moving the patch from `ffmpeg` to `ffmpegFull`.

I agree that the `patchPhase` should probably not be used like that.

I'll update the PR to convert the "normal" patching into prePatch and use the same `fetchpatch` there was with the `ffmpeg` package.
