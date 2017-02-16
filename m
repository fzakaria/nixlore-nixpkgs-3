From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.25 problems
Date: Thu, 16 Feb 2017 19:38:36 +0000
Message-ID: <22874.c280435784@nixpkgs.nixlore.dev>
In-Reply-To: <22874@nixpkgs.nixlore.dev>
References: <22874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22874#issuecomment-280435784
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the mass breakage is due to glibc adding `getrandom()`.  `man getrandom` claims it's supported since linux-3.17 &ndash; @edolstra: any chance some of Hydra's build slaves running an older kernel?  The ENOSYS errors returned from python would suggest that.
