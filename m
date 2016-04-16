From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: can't cross compile
Date: Sat, 16 Apr 2016 06:20:10 +0000
Message-ID: <14664.c210745537@nixpkgs.nixlore.dev>
In-Reply-To: <14664@nixpkgs.nixlore.dev>
References: <14664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14664#issuecomment-210745537
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've changed the way we build glibc by default, and things just aren't that simple to work in every platform/config.

The "static" output is due to `outputs = [ ... "static" ]` and "debug" output due to `separateDebugInfo = true;`.
