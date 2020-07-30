From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.30 libraries link to glibc-2.27
Date: Thu, 30 Jul 2020 20:51:25 +0000
Message-ID: <84043.c666688061@nixpkgs.nixlore.dev>
In-Reply-To: <84043@nixpkgs.nixlore.dev>
References: <84043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84043#issuecomment-666688061
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect using Ubuntu's `ldd` on a library won't tell the story right.  There's no "interpreter" in *.so files (in the sense of `patchelf --print-interpreter`), and using a different one (Ubuntu's) won't produce the same result.
