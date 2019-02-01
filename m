From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting network-manager.service breaks plasma-nm of running session
Date: Fri, 01 Feb 2019 17:04:31 +0000
Message-ID: <52984.c459793257@nixpkgs.nixlore.dev>
In-Reply-To: <52984@nixpkgs.nixlore.dev>
References: <52984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52984#issuecomment-459793257
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we have 2 options:

- do not restart network-manager.service at rebuild switch, at least if Plasma is enabled. This is the easiest option
- try to encapsulate all depending services (kwallet and other stuff) as user services and restart them as well. This requires invesgating which services are actually involved in this bug
