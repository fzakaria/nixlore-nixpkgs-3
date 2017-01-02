From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builders should use ${stdenv.shell} instead of /bin/sh
Date: Mon, 02 Jan 2017 18:37:41 +0000
Message-ID: <183.c270006618@nixpkgs.nixlore.dev>
In-Reply-To: <183@nixpkgs.nixlore.dev>
References: <183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183#issuecomment-270006618
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to be able distinguish between using `sh` and `bash`. If `${stdenv.shell} ` can be assumed to be bash compatible (also *which* Bash?), then I would also like to have a `${stdenv.posix_shell} `which is just plain old `/bin/sh`. `/bin/sh` is a part of POSIX, so it seems weird if that doesn't work or is considered to be "wrong", but perhaps this is related to allow cross builds to work. 

The motivation for getting rid of `/bin/sh` seems to be lacking. So, while there might be a motivation, this ticket doesn't contain one and I am not in favor of "fixing" this, until there is a motivation in the ticket.
