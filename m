From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Curl bug makes nix all mental. One-line fix.
Date: Mon, 02 Jul 2012 17:28:00 +0000
Message-ID: <28.c6714442@nixpkgs.nixlore.dev>
In-Reply-To: <28@nixpkgs.nixlore.dev>
References: <28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28#issuecomment-6714442
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm okay because I've got the update. :)
The packages that really must be rebuilt are Nix and Perl.

I am running on a bit of a strange system. I'm trying to run /nix
along side RHEL3 from 2002 with 2.4 kernel. It's going okay, but I
think I need to downgrade glibc back to 2.3.6 or move to uclibc before
I'll ever get a web browser running because of some big change to
kernel threading technology. It might be a factor in the curl problem.
Apparently kernel threading is sketchy for several years of 2.6 as
well which sticks it to embedded developers who are stuck with this or
that antiquated kernel patched for their specific chip.

Anyway, it was easy to find people complaining about this buggy
version of curl on the internet so it might affect other people. It is
kind of insidious because it is intermittent. Since Nix has failover
logic it makes it do strange things.

On Sun, Jul 1, 2012 at 9:17 PM, Shea Levy
reply@reply.github.com
wrote:

> Ah, for some reason I assumed curl was part of the stdenv standard $PATH. Makes sense that it wouldn't be. I'll test the patch then merge  if all is well.
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/28#issuecomment-6700235

## 

## 

Michael
