From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install hang on https://cache.nixos.org/nix-cache-info (SSL issue ?)
Date: Sun, 02 Aug 2015 10:13:24 +0000
Message-ID: <9081.c127012004@nixpkgs.nixlore.dev>
In-Reply-To: <9081@nixpkgs.nixlore.dev>
References: <9081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9081#issuecomment-127012004
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the time to test it with the same curl version. I have a different-one on my machine that initiates the connection with TLSv1.2 so I assumed that was the issue.
I don't understand why CloudFront would work using HTTP but not HTTPS unless it was a software error. I have seen situations where the responses get lost but then the TCP handshake wouldn't complete and plain HTTP wouldn't work.
After running the same command a lot of time I had one instance where the response would hang after the HTTP headers being returned.
