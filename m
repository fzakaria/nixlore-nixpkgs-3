From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-tmpfiles /tmp cleanup surprises applications and cannot easily be overridden
Date: Sun, 03 May 2020 00:02:03 +0000
Message-ID: <86600.c623031531@nixpkgs.nixlore.dev>
In-Reply-To: <86600@nixpkgs.nixlore.dev>
References: <86600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86600#issuecomment-623031531
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 let's see what upstream has to say on the lexicographical order.

Any chance you could run your services with `PrivateTmp=yes`? That way, they also shouldn't be removed by systemd-tmpfiles…
