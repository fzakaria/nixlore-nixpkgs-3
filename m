From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: Add NSS modules path to dbus system bus service
Date: Fri, 25 Sep 2020 23:06:34 +0000
Message-ID: <41635.c699205116@nixpkgs.nixlore.dev>
In-Reply-To: <41635@nixpkgs.nixlore.dev>
References: <41635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41635#issuecomment-699205116
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the super later (2 years late!) comment.

It would've been very useful if this commit would have told what exactly was breaking.

  @spacefrogg do you have any more context what breakage exactly was fixed with this? What exactly do you mean by "dbus seems to resolve user IDs directly via glibc" ? 
`libc` is responsible for shelling out to `nscd`; not `dbus`. So the rationale of this commit doesn't make too much sense to me.  DBUS calls glibc, and glibc calls ncsd. Why would ncsd be bypassed?
 If it does get bypassed that's a serious bug somewhere else and this kind of "masks" the original source of the issue. 

> Adding the respective NSS modules to the service's environment solves the issue
the same way it does for nscd.

The _sole reason_ why we run nscd is so that _all services_ resolve nss modules through it, such that we don't have to sed `LD_LIBRARY_PATH` everywhere.   So we shouldn't be "fixing things the same way as we did for nscd" as that means that nscd wasn't working as expected. Which is a serious bug.

I'm kind of inclined to revert this; as `nscd` should be the sole source of  `nss_*` calls to avoid ABI issues.
I have a feeling this patch might blow up in our faces sometime in the future. 

@edolstra thoughts on this patch?
