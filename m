From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-tmpfiles /tmp cleanup surprises applications and cannot easily be overridden
Date: Mon, 04 May 2020 14:44:17 +0000
Message-ID: <86600.c623507012@nixpkgs.nixlore.dev>
In-Reply-To: <86600@nixpkgs.nixlore.dev>
References: <86600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86600#issuecomment-623507012
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any chance you could run your services with `PrivateTmp=yes`? That way, they also shouldn't be removed by systemd-tmpfiles…

I will have to investigate that for my own program, but the problem with it is that _arbitrary_ programs may have that assumption that their temp dirs must not disappear from under them, and it's a big task to read all the the code.
