From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fully support large file on x86-32
Date: Sun, 04 Oct 2015 10:39:41 +0000
Message-ID: <10181.c145336028@nixpkgs.nixlore.dev>
In-Reply-To: <10181@nixpkgs.nixlore.dev>
References: <10181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10181#issuecomment-145336028
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I get the libseccomp error because pkg-config has a problem reading libseccomp.pc xD 

@vcunat @edolstra do you think it's worth a try to set those cflags in `stdenv/setup`? Would you accept a PR on that? Otherwise we have to officially say we don't support 32bit programs on 64bit filesystems (which includes nfs 64bit filesystems, most probably external usb drives, ecc.).
