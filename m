From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fix widevine
Date: Sun, 05 May 2019 23:37:08 +0000
Message-ID: <60833.c489473391@nixpkgs.nixlore.dev>
In-Reply-To: <60833@nixpkgs.nixlore.dev>
References: <60833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60833#issuecomment-489473391
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't that build fast if you use your channel's chromium version?

No, because you still need to apply a patch to the original source code and enable the `enable_widevine` gnFlags. In any case, here's the patch of what I have so far: [symlinkJoin.txt](https://github.com/NixOS/nixpkgs/files/3146163/symlinkJoin.txt) (apply on top of this PR)

 It doesn't work, and my guess is that it's because of how chromium decides on a search path for the shared object (I assume that it still looks in the original chromium-unwrapped directory, rather than the result of the `symlinkJoin`).
