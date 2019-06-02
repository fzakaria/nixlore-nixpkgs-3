From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.interfaces.<name?>.proxyARP doesn't enable IPv4 forwarding
Date: Sun, 02 Jun 2019 19:07:47 +0000
Message-ID: <62339.c498057153@nixpkgs.nixlore.dev>
In-Reply-To: <62339@nixpkgs.nixlore.dev>
References: <62339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62339#issuecomment-498057153
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be interesting to know the reason behind removing this in the first place. b250ac9 seems to state that the intention of this commit seems to have been to remove non-existent sysctl options, but `net.ipv4.conf.all_forwarding` clearly exists as sysctl option, so maybe something is going on here, that I'm not seeing at the moment.
