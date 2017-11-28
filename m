From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] common-updater: use nix-prefetch-url to get new hash
Date: Tue, 28 Nov 2017 13:43:13 +0000
Message-ID: <31627.c347527064@nixpkgs.nixlore.dev>
In-Reply-To: <31627@nixpkgs.nixlore.dev>
References: <31627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31627#issuecomment-347527064
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg i am having the same issue with single-quotes in the checksum with nix-unstable 1.12. 
However simply adding an older version of nix to the path does not solve the issue.
It seems like the nix-daemon responds differently from before, e.g. :

nix-daemon 1.11:
```
output path ‘/nix/store/6vrsawvsmah5jd2gsl15y9229lqyc3rk-source‘ has r:sha256 hash ‘031ndvinsypagpkdszxjq0hj91ijq9zx4dzk53sz7il7s3zn65c7‘ when ‘000...000‘ was expected
```
nix-daemon unstable 1.12:
```
output path '/nix/store/6vrsawvsmah5jd2gsl15y9229lqyc3rk-source' has r:sha256 hash '031ndvinsypagpkdszxjq0hj91ijq9zx4dzk53sz7il7s3zn65c7' when '000...000' was expected
```
