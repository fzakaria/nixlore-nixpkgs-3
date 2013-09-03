From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libffi: Does not build on OSX 10.7.5
Date: Tue, 03 Sep 2013 19:14:33 +0000
Message-ID: <907.c23739032@nixpkgs.nixlore.dev>
In-Reply-To: <907@nixpkgs.nixlore.dev>
References: <907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/907#issuecomment-23739032
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it does build on hydra, but there seem to be impurities, not just on darwin. At the very least we don't want the configure script to detect -march= according to the build machine (I see corei7-avx and amdfam10 in hydra logs). This can be serious, as many packages depend on libffi through mesa or llvm (I don't know how strongly they depend).
