From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: pull a bug work-around from Arch (i686-only ATM)
Date: Thu, 02 Jan 2014 10:45:06 +0000
Message-ID: <1446.c31445999@nixpkgs.nixlore.dev>
In-Reply-To: <1446@nixpkgs.nixlore.dev>
References: <1446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1446#issuecomment-31445999
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't noticed affecting x86_64, and the Arch bug is also only filed against 32-bit versions (although they patch it unconditionally). Certainly feel free to drop the conditional -- it was just to limit a rebuild ATM, as it seemed to nave no effect elsewhere (I planned e.g. to port it to stdenv-updates without the condition).

Yes, it looks like using SIMD even on i686, based on runtime CPU detection. I wonder if the problem is even reported upstream.
