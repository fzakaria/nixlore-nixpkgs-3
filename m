From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa_noglu.drivers closure size increase
Date: Sat, 24 Sep 2016 13:29:32 +0000
Message-ID: <18840.c249364916@nixpkgs.nixlore.dev>
In-Reply-To: <18840@nixpkgs.nixlore.dev>
References: <18840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18840#issuecomment-249364916
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this is rather hard. For example, mesa uses `LLVM_LIBDIR=`$LLVM_CONFIG --libdir``, i.e. it doesn't indicate that it wants to use shared libraries. ~~Maybe we should make the shared mode default.~~ EDIT: it was shared by default already; the mistake was in my patch.
