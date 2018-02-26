From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.kubernetes: init at 5.0.0
Date: Mon, 26 Feb 2018 14:49:23 +0000
Message-ID: <35668.c368527007@nixpkgs.nixlore.dev>
In-Reply-To: <35668@nixpkgs.nixlore.dev>
References: <35668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35668#issuecomment-368527007
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say we just remove that dependency in `prePatch`, it's definitely not needed for our Python 2.7:
```
nix-shell -p python27 --run 'python -c "from ssl import match_hostname"'
```
