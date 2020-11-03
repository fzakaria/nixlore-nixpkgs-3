From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renewals fail due to DNS being unavailable during switch
Date: Tue, 03 Nov 2020 22:30:59 +0000
Message-ID: <85794.c721408110@nixpkgs.nixlore.dev>
In-Reply-To: <85794@nixpkgs.nixlore.dev>
References: <85794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85794#issuecomment-721408110
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm reopening this issue as it wasn't entirely solved by #99901. I've been looking into it further and the only real solution to verify that DNS is working during startup would be to push it into a `preStart` script or to proceed with something like this: https://github.com/go-acme/lego/pull/1280
