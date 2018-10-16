From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage jupyter notebook not working
Date: Tue, 16 Oct 2018 22:08:16 +0000
Message-ID: <48544.c430418408@nixpkgs.nixlore.dev>
In-Reply-To: <48544@nixpkgs.nixlore.dev>
References: <48544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48544#issuecomment-430418408
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report :)

The immediate cause for the error is that `<sage.lib>/share/jupyter/kernels/sagemath/kernel.json` contains ` "argv": ["/build/sage-src-8.3/bin/sage, ..."` while it should be ` "argv": ["<sage>/bin/sage", ...`.

I have never used jupyter so I'm not sure if that is all. Integrating with https://github.com/NixOS/nixpkgs/pull/33673 would probably be good / maybe be necessary. I don't know when/if I'll get to debugging this since I don't currently use it myself, but I'll happily help you do it if you want to try.

Note that the regular sage cli does work.
