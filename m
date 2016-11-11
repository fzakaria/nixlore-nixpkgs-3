From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dnscrypt: Auto-restart
Date: Fri, 11 Nov 2016 23:44:07 +0000
Message-ID: <20303.c260081504@nixpkgs.nixlore.dev>
In-Reply-To: <20303@nixpkgs.nixlore.dev>
References: <20303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20303#issuecomment-260081504
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, the behavior I've always observed is that when the dnscrypt-proxy service unit goes down for whatever reason, socket activation ensures that it'll come back up again as soon as a new DNS query occurs. In that sense, auto-restarting is unnecessary.

Can you elaborate?
