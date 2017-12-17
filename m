From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway unset LD_LIBRARY_PATH if this var is not exposed at build-time
Date: Sun, 17 Dec 2017 15:11:33 +0000
Message-ID: <32755.c352262437@nixpkgs.nixlore.dev>
In-Reply-To: <32755@nixpkgs.nixlore.dev>
References: <32755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32755#issuecomment-352262437
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ne-sted 
Also
https://github.com/swaywm/sway/blob/master/sway/sway-security.7.txt#L30
https://github.com/hwoarang/uClibc/blob/master-metag/ldso/man/ld.so.8#L19 (our sway module uses setuid wrapper)
I can't figure anything smarter than just https://github.com/gnidorah/nixpkgs/commit/822e78927d0e6e16ba5b849bd45b6b1f1c618175. Will go as part of https://github.com/NixOS/nixpkgs/pull/32285
/cc @primeos
