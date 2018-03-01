From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv fails to build
Date: Thu, 01 Mar 2018 22:04:03 +0000
Message-ID: <36186.c369746869@nixpkgs.nixlore.dev>
In-Reply-To: <36186@nixpkgs.nixlore.dev>
References: <36186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36186#issuecomment-369746869
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log output provided suggests a build failure of `libsForQt5.mlt` (aka `mlt-qt5`). Bumping `mlt` to the latest upstream release appears to fix the build failure (and allows dropping glibc 2.26 compat patches, now included upstream). As alternative applying https://github.com/mltframework/mlt/commit/9076b7100f5dd028cfd710735da27e47e63b57ea.patch on top of 6.4.1 also fixes the build failure.
I haven't tested or verified either of those options beyond checking the package builds.
