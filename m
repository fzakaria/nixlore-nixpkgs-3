From: "eskimor" <eskimor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix coturn to also come properly up if dhcpcd is used.
Date: Sat, 16 Sep 2017 09:16:47 +0000
Message-ID: <29415.c329956903@nixpkgs.nixlore.dev>
In-Reply-To: <29415@nixpkgs.nixlore.dev>
References: <29415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29415#issuecomment-329956903
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason not to just listen on the wildcard addresses? With a truly dynamic IP, I'm not sure how usefully you could do anything else.

I don't know, why coturn does not simply use a wild card address - by default it seems to gather all addresses and listens on them, if an ip is missing, it just won't listen there. 

With a truly dynamic ip this won't work anyway, that's correct. But in my case it is only semi-dynamic, just automated configuration really. In any case, I will look into network-online.target and will fix this PR accordingly.
