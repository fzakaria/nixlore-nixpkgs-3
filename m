From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stdenv size regression
Date: Tue, 07 Jan 2014 10:12:08 +0000
Message-ID: <1469.c31726031@nixpkgs.nixlore.dev>
In-Reply-To: <1469@nixpkgs.nixlore.dev>
References: <1469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1469#issuecomment-31726031
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What should be the preferred solution? Leaving stdenv depend on impure bash doesn't seem good. My preliminary idea: construct such packages to take interpreter from current $PATH (which will be from bootstrap-tools on bootstrapping; e.g. just running through `/usr/bin/env` is much purer), then building stdenv bash by using these, and use it for wrapping the results (without another rebuild) so that bash is fixed for them.
