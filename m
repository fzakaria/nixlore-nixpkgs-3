From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container with privateNetwork fails to start if name is too long
Date: Fri, 16 Apr 2021 07:14:04 +0000
Message-ID: <38509.c820968635@nixpkgs.nixlore.dev>
In-Reply-To: <38509@nixpkgs.nixlore.dev>
References: <38509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-820968635
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deliciouslytyped ah, I see your point now (from that linked pull request):

> It's a value nixpkgs generates, instead of deriving it from the environment.

Yes, in this sense the best solution would be to check kernel version during `nixos-rebuild switch` (or a similar command); I started with an assertion, because I wasn't sure how to implement it otherwise 😛 

I'll try to come up with some solution over the weekend, but pull requests changing that build-time assertion into a runtime one are more than welcome 🙂
