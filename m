From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add visual studio code editor
Date: Sun, 03 Apr 2016 07:18:13 +0000
Message-ID: <14418.c204897515@nixpkgs.nixlore.dev>
In-Reply-To: <14418@nixpkgs.nixlore.dev>
References: <14418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14418#issuecomment-204897515
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The flag dontPatchELF is needed, because in the fixupPhase the added $out/bin rpath is automatically removed. Additionally, both dontPatchELF & dontStrip need to be set to false in order for the binary to run without segfault.

It's generally better to run `patchelf` in `postFixup`. That way you shouldn't need to disable the automating stripping and patchelfing. (Stripping a patchelfed file breaks it sometimes.)
