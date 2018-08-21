From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/curator: init elasticsearch curator
Date: Tue, 21 Aug 2018 15:43:56 +0000
Message-ID: <44340.c414721647@nixpkgs.nixlore.dev>
In-Reply-To: <44340@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340#issuecomment-414721647
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great we're getting closer! I pushed some more fixes to your branch. In the end you might want to squash all of them.

Could you look into fixing the `elasticsearch-curator` python package because building it fails with:

```
nix-build -A python36Packages.elasticsearch-curator
...
Collecting requests-aws4auth>=0.9 (from elasticsearch-curator==5.5.4)
  Could not find a version that satisfies the requirement requests-aws4auth>=0.9 (from elasticsearch-curator==5.5.4) (from versions: )
No matching distribution found for requests-aws4auth>=0.9 (from elasticsearch-curator==5.5.4)
```

I see we don't have a package for [`requests-aws4auth`](https://pypi.org/project/requests-aws4auth/) so that needs to be packaged.
