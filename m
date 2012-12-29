From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Raspberry-Pi stdenvLinux support
Date: Sat, 29 Dec 2012 22:27:49 +0000
Message-ID: <234.c11758517@nixpkgs.nixlore.dev>
In-Reply-To: <234@nixpkgs.nixlore.dev>
References: <234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234#issuecomment-11758517
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More complicated... I had bootstrap-tools with glibc 2.13, building 2.17. But in 2.17 they changed the name of ld.so for hardfp. And our bootstrap doesn't support changing the ld.so, because we don't start with a libc-less gcc. Specifically, libstdc++ gets broken because it's dynamically linked to ld.so.
