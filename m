From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc 3.x broken by glibc update
Date: Mon, 11 Mar 2013 12:55:28 +0000
Message-ID: <369.c14711624@nixpkgs.nixlore.dev>
In-Reply-To: <369@nixpkgs.nixlore.dev>
References: <369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369#issuecomment-14711624
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Mar 11, 2013 at 03:57:53AM -0700, Peter Simons wrote:

> Both gcc 3.3.6 and 3.4.6 fail to compile after the recent glibc update:
> 
> ```
> ../../gcc-3.4.6/gcc/unwind-dw2.c: In function `uw_frame_state_for':
> ../../gcc-3.4.6/gcc/unwind-dw2.c:1031: error: field `info' has incomplete type
> ```
> 
> Building gcc 3.3.6 is important, because it provides the ancient `libstdc++.so.5` library that some software still needs.

The java netscape plugin, for example.
