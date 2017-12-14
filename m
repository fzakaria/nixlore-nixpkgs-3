From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pqiv: add dependencies needed to enable all backends
Date: Thu, 14 Dec 2017 20:16:41 +0000
Message-ID: <32678.c351823925@nixpkgs.nixlore.dev>
In-Reply-To: <32678@nixpkgs.nixlore.dev>
References: <32678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32678#issuecomment-351823925
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, as far as closure sizes and thoughts on backends to use by default:

Current / minimal backends: **140MB**
Adding libarchive, libwebp: **142MB**
Adding libarchive, libwebp, poppler: **161MB**
... + libspectre (PS support) : **224MB**
... + imagemagick (misc): **247MB**
... + ffmpeg (video): **287MB**

Seems libarchive/libwebp might as well be included, not sure which of the rest are reasonable defaults.

Video seems like an opt-in backend, since it's relatively heavy-weight and [pqiv doesn't support sound](https://github.com/phillipberndt/pqiv/issues/100).
Imagemagick backend supports a number of things, [including PDF/PS and PSD support, apparently](https://github.com/phillipberndt/pqiv/blob/c1f24e9f7384aae8fffe7b0a12e6b94d1aec2139/backends/wand.c#L193)?
