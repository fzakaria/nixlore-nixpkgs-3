From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-adfs: 1.12.3 -> 1.17.0
Date: Tue, 10 Sep 2019 02:44:19 +0000
Message-ID: <68183.c529744919@nixpkgs.nixlore.dev>
In-Reply-To: <68183@nixpkgs.nixlore.dev>
References: <68183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68183#issuecomment-529744919
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointers guys; this appears to be working in all contexts now:

```
$ for attr in aws-adfs python3Packages.aws-adfs python2Packages.aws-adfs; do $(nix-build -A $attr)/bin/aws-adfs --version; done
1.17.0
1.17.0
1.17.0
```
