From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Don't kill kthreads during bootup
Date: Fri, 06 May 2016 16:44:03 +0000
Message-ID: <15275.c217494431@nixpkgs.nixlore.dev>
In-Reply-To: <15275@nixpkgs.nixlore.dev>
References: <15275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15275#issuecomment-217494431
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viric: I've added an exempt of the init process just to be absolutely sure, as detailed in 67223ee205364afb203361b134f16b890c4d726c. The kill is shortly before switching to stage 2, so I don't think we need to exempt `tee` from the killing.

@edolstra: Well, there could be plenty of others, anything that goes into the hooks prior to the killing spree. As for the kernel module: The implementation is quite simple and it's not exclusively useful for just stage 1 but for other things during the boot process. I'd keep it to make sure that regardless of this bug we don't kill kernel threads. If the maintenance burden gets too high, we can still drop it.
