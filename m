From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: Fix OpenCV build on non NixOS platform
Date: Tue, 16 May 2017 09:52:20 +0000
Message-ID: <25814.c301732737@nixpkgs.nixlore.dev>
In-Reply-To: <25814@nixpkgs.nixlore.dev>
References: <25814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25814#issuecomment-301732737
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arch Linux have something like `/lib64/libz.so` in its filesystem, then [these code](https://github.com/opencv/opencv/blob/f34b2f7b8d10271d0e16bcab174bdacd51365f4f/CMakeLists.txt#L137-L163) add impure pathes to `CMAKE_LIBRARY_PATH`.

Because cmake tries to use those impure libraries, ld reports ``impure path `/lib64/libz.so' used in link``, as reported in #21994 (Note that nix's ld have ability to detect impure library being linked)
