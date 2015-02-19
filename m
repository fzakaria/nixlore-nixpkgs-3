From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing symbol for glxinfo
Date: Thu, 19 Feb 2015 19:43:55 +0000
Message-ID: <6364.c75121608@nixpkgs.nixlore.dev>
In-Reply-To: <6364@nixpkgs.nixlore.dev>
References: <6364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6364#issuecomment-75121608
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems due to some kind of glibc mismatch - when binaries depending on different glibc versions are dynamically linked together. A comment with a hint https://bugs.archlinux.org/task/42188#comment128158.

I no longer remember the linking mechanisms to see how to avoid the problem, and it might be nontrivial, as using multiple glibc versions on one system isn't too common AFAIK.
