From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ping6: raw socket: Operation not permitted
Date: Sun, 09 Jan 2022 11:53:14 +0000
Message-ID: <85345.c1008283181@nixpkgs.nixlore.dev>
In-Reply-To: <85345@nixpkgs.nixlore.dev>
References: <85345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85345#issuecomment-1008283181
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ping6` doesn't exist on the base system at all, while `ping` does, so people already made the exercise of bringing `inetutils` in `$PATH`.

I think the problem here is that our whole suid wrapper situation isn't properly documented.

I opened https://github.com/NixOS/nixpkgs/issues/154128 for that, but I don't think we should also start shipping the (more outdated) `inetutils` command by default.
