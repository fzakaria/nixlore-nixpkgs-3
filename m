From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc: purity problems with `/bin/sh` used to implement `system(3)`
Date: Sun, 20 Dec 2020 15:13:26 +0000
Message-ID: <1424.c748620319@nixpkgs.nixlore.dev>
In-Reply-To: <1424@nixpkgs.nixlore.dev>
References: <1424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-748620319
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow forgot all about that discussion. It seems like we don't have a resolution everybody likes?

Currently afaict the impurity still exists, especially when sandboxing is not available. The proposed solutions are combining glibc and sh in a single package, or using sandboxing features (not always available).
