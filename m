From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Mon, 06 Nov 2017 10:35:52 +0000
Message-ID: <31263.c342109490@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-342109490
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand glibc and the patch correctly, this applies for shared glibc but not for static one (`_dl_non_dynamic_init` also calling `_dl_init_paths`).  To include that case, the new code could be moved to `_dl_init_paths` directly, but I can't see any use case for such a combination, so I'm inclined to keep the current approach.
