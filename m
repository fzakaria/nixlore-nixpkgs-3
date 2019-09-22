From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/modules-closure.sh: fix the modules closure
Date: Sun, 22 Sep 2019 11:09:26 +0000
Message-ID: <66235.c533872347@nixpkgs.nixlore.dev>
In-Reply-To: <66235@nixpkgs.nixlore.dev>
References: <66235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66235#issuecomment-533872347
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I had to touch that line some more, to place the comment somewhere sane. While doing that, I noticed, that I don't understand how the exit status test is supposed to work (even in the original version). I think its supposed to cover the case where `modprobe` exists with nonzero exit status, but that will get swallowed by the pipe.
