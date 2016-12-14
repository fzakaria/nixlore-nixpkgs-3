From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd.service does not shut down cleanly
Date: Wed, 14 Dec 2016 07:42:27 +0000
Message-ID: <21136.c266965030@nixpkgs.nixlore.dev>
In-Reply-To: <21136@nixpkgs.nixlore.dev>
References: <21136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21136#issuecomment-266965030
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ntpd probably hangs in some system call during that period. The 90 seconds should give you enough time to use `strace -p` to find out which one. This should more or less explain what is going on wrong your machine.
