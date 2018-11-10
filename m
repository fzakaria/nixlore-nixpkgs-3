From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Sat, 10 Nov 2018 12:26:49 +0000
Message-ID: <46020.c437580456@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-437580456
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current solution already should not leave any partial references since it replaces the whole length of the `RPATH` entry with `NULL` bytes before writing the `new_rpath`. Keeping the trailing part of `old_rpath` will not help with the potential Xorg issue because it will most definitely be stripped (the paths at the end are the ones added by `ld-wrapper`). I do not see how is the proposed solution any better than the current one.
