From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Fix standalone gcc
Date: Wed, 09 Aug 2017 00:35:09 +0000
Message-ID: <28021.c321119280@nixpkgs.nixlore.dev>
In-Reply-To: <28021@nixpkgs.nixlore.dev>
References: <28021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28021#issuecomment-321119280
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not understand this fully yet, but this failure is caused by https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318161946 . I assumed that libraries used from `/nix/store` during compilation do not disappear after compilation, but this is not the case when building `qt5.qttools`: it seems that there is `/nix/store/…-qttools-5.9.1/lib/libQt5Xml.so` during compilation of `lupdate` (and other binaries), so `ld-wrapper` is content to add an rpath for `qttools` without adding an rpath for `qtbase`, then this symlink disappears, and finally `patchelf --shrink-rpath` deletes now useless rpath for `qttools`…
