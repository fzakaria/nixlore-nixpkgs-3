From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcrypt for hashedPassword(?)
Date: Fri, 10 Jun 2016 08:00:07 +0000
Message-ID: <11201.c225117613@nixpkgs.nixlore.dev>
In-Reply-To: <11201@nixpkgs.nixlore.dev>
References: <11201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11201#issuecomment-225117613
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat but does using a fast primitive mean that the overall construction is broken? I'm curious about what the evidence for that is, not being a cryptographer. What is the difference in dollar cost of reversing SHA-512 based `crypt()` with a reasonable iteration count vs `bcrypt()`? This is the metric used by the scrypt paper, which regrettably only considers md5 and DES based `crypt()` variants. My understanding of that paper is that `bcrypt()`'s memory usage is constant, only increasing in CPU time, which is what you appear to also accomplish by increasing the number of SHA iterations.

Anyway, if switching to `bcrypt` makes people feel good, then why not, but I'd be interested in seeing a principled comparison, to know what the actual gain is.
