From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nonexistent directories in PATH
Date: Fri, 07 Jul 2017 21:03:28 +0000
Message-ID: <27195.c313792354@nixpkgs.nixlore.dev>
In-Reply-To: <27195@nixpkgs.nixlore.dev>
References: <27195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27195#issuecomment-313792354
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's good for our purposes, but I also think it deviates from expected behavior for `fenv` in general because `bash` doesn't do such checks and will happily add such paths, and it also means that NixOS users using fish will have additional environment differences to NixOS users using bash. Do we care about that?

Maybe as an alternative (I don't love this) , we can check for a non-existent path and in that case redirect stderr for that ´set´ call to a log file or `/dev/null`?

This way we'll get identical environments to those of bash users but still suppress those warnings.

What do you think?
