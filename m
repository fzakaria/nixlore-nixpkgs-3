From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-chromiumos: remove 3.14
Date: Sun, 23 Apr 2017 13:50:18 +0000
Message-ID: <25146.c296444676@nixpkgs.nixlore.dev>
In-Reply-To: <25146@nixpkgs.nixlore.dev>
References: <25146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25146#issuecomment-296444676
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mic92 wrote:
> Seems to be still actively maintained (last commit yesterday).
> https://chromium.googlesource.com/chromiumos/third_party/kernel/+/chromeos-3.14

It's not maintained by kernel.org anymore. However, if you'd alternatively prefer to switch the .nix here to a more recent commit from the chromeos people, and then make sure to track their git repo carefully, that'd be a satisfactory solution to me. But IMHO it's easier and probably better to just get rid of ancient kernels.

> Maybe we can increase the patch level version, if we can identify a compatibility with the corresponding lts release.

If you go this route, be very very certain you do this perfectly, since a lot of #ifdef hackery relies on you getting it perfect. O_o
