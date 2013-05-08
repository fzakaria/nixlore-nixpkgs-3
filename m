From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merging x-updates
Date: Wed, 08 May 2013 22:23:05 +0000
Message-ID: <490.c17637913@nixpkgs.nixlore.dev>
In-Reply-To: <490@nixpkgs.nixlore.dev>
References: <490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490#issuecomment-17637913
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that now this only breaks clang, I'll try to fix it. But **please**, someone test the mesa drivers. They got split into `mesa_drivers` (all at once ATM, around 200 MB + 80 MB LLVM). Something will be needed in NixOS to make the server find the drivers, probably similar as for nvidia.

I rebuilt my system with the updates, and all including 3D games works fine (without NixOS change, on nvidia proprietary driver).

I suppose we really want to resolve this **quickly**, as we're directly on master. Reverting to mesa-8 would be an option, but I believe it's better to step forward: do this split, quickly test it, and commit it.
