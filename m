From: "KiyoNetcat" <KiyoNetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_7_4.nvidiaPackages.legacy_580.mod
Date: Sat, 26 Dec 2026 16:03:37 +0000
Message-ID: <607411.c8097292839@nixpkgs.nixlore.dev>
In-Reply-To: <607411@nixpkgs.nixlore.dev>
References: <607411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607411#issuecomment-8097292839
X-GitHub-Login: KiyoNetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like nvidia has an official compat branch, but that only fixes the open version of the driver. Is there a specific reason why you're using the closed-source version? [@thetayloredman](https://github.com/thetayloredman)
> 
> See https://github.com/NVIDIA/open-gpu-kernel-modules/commits/580-linux-compat/

hi, the open source version only supports Turing or newer, so users with an older GPU are stuck using the closed-source version of these drivers. furthermore, to my knowledge, the latest version of nvidia drivers does support Turing and newer, so a majority of users who are using the `legacy_580` drivers likely have an older GPU that would be broken by switching to either the latest drivers or the open-source versions of them.
