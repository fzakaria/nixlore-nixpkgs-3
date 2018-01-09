From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust build support: Find Cargo.lock file upwards in tree
Date: Tue, 09 Jan 2018 10:26:20 +0000
Message-ID: <30412.c356243575@nixpkgs.nixlore.dev>
In-Reply-To: <30412@nixpkgs.nixlore.dev>
References: <30412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30412#issuecomment-356243575
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there is still an explicit check for Cargo.lock in the current directory. But I suspect if it was removed things would still work. If possible I would like to leave the directory-finding to the tools of choice as opposed to writing out own.

I would appreciate if you could try out the current head, and try removing the checks. Just make sure that we still required locked packages *somewhere*.
