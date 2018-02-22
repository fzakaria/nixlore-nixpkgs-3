From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 1.3.52 -> 4.1.9 and refactor
Date: Thu, 22 Feb 2018 09:57:53 +0000
Message-ID: <34194.c367628420@nixpkgs.nixlore.dev>
In-Reply-To: <34194@nixpkgs.nixlore.dev>
References: <34194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34194#issuecomment-367628420
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@scarmiglione Very strange, I just now tried to bump DisplayLink's version in our existing package and the binary (`DisplayLinkManager`) works. About hardening: I guess that's because I try to build the package on master which has newer something. I've fixed it with disabling fortify hardening for evdi (DisplayLink's kernel driver).

Can you try building https://github.com/abbradar/nixpkgs/commits/displaylink and verifying if resulting binary fails for you?
