From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc fails to build on release-17.09
Date: Tue, 23 Jan 2018 20:08:24 +0000
Message-ID: <34189.c359914276@nixpkgs.nixlore.dev>
In-Reply-To: <34189@nixpkgs.nixlore.dev>
References: <34189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34189#issuecomment-359914276
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The glibc update does contains some changes around stack edge cases, and it's out-of-stack test what fails in rustc.  Currently it seems that the test is wrong, as newer rustc does pass.
