From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Keep libgcc_s.so.1 around in the glibc out dir
Date: Tue, 12 Aug 2014 12:39:48 +0000
Message-ID: <3548.c51908079@nixpkgs.nixlore.dev>
In-Reply-To: <3548@nixpkgs.nixlore.dev>
References: <3548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3548#issuecomment-51908079
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can do a bigger discussion around possible solutions (as I started on the mailing list), but my TLDR reply is: http://gcc.gnu.org/onlinedocs/libstdc++/manual/abi.html

The libgcc_s.so.1 will be officially backward compatible until the version at the end of the file name doesn't change.  And if some program is trying to dlopen libgcc_s.so.2 and we only provide libgcc_s.so.1, then it'll be an error message anyway.  So I don't see the harm in providing a somewhat version (btw objdump revealed no big differences).  I've rebuilt everything up to GHC this way and everything worked as expected with the following test program: https://github.com/nilcons/gcc_s
