From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: some drivers have problems with llvm-3.7
Date: Sat, 23 Jan 2016 20:28:08 +0000
Message-ID: <11467.c174218748@nixpkgs.nixlore.dev>
In-Reply-To: <11467@nixpkgs.nixlore.dev>
References: <11467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11467#issuecomment-174218748
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange. Mainly, it shouldn't matter what mesa you _build_ against but which you _run_ against, i.e. `/run/opengl-driver/lib` that should be pointed-to by `$LD_LIBRARY_PATH` and populated by `mesa_drivers` (if you use those).
