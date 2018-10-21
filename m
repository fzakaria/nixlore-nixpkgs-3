From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Sun, 21 Oct 2018 22:38:39 +0000
Message-ID: <46020.c431710367@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-431710367
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I forgot about that. I would expect `rodata` sharing to be used more widely than in Xorg; will need to do more research about when it is triggered.

Weirdly, now the rest of the `old_rpath` seems to be filled with `X`s even when I just replace it as before (no clearing). [Debug print](https://github.com/NixOS/nixpkgs/files/2498327/meson-debug.patch.txt) confirms that there is not that many `X`s in either `old_path` or `new_rpath`. **Edit:** those are most likely from `strip`.
