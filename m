From: "uskudnik" <uskudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idea.idea-ultimate: 2017.1.2 -> 2017.1.3
Date: Wed, 07 Jun 2017 15:20:22 +0000
Message-ID: <26425.c306828545@nixpkgs.nixlore.dev>
In-Reply-To: <26425@nixpkgs.nixlore.dev>
References: <26425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26425#issuecomment-306828545
X-GitHub-Login: uskudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phile314  Ah, my bad - I was first using non-base32 hash and when I switched to base32 I forgot to add `--flat` argument (and didn't re-run entire testing process at that point).

Amended my commit and forced pushed, should be good now.

P.S. I'm rather surprised that travis didn't detect this? Is that desired behavior? Should I open a new issue about it?

````
$ nix-hash --type sha256 --base32 /nix/store/zy23qvggw23g2q46ikpcgv8zm73jsrn6-ideaIU-2017.1.3-no-jdk.tar.gz
1236vq56fjx30fnkqzjdz56g8hapld1lzrcd7c7fkr8wpzgg5nzg

$ nix-hash --type sha256 --base32 /nix/store/zy23qvggw23g2q46ikpcgv8zm73jsrn6-ideaIU-2017.1.3-no-jdk.tar.gz --flat
1gl62zrs3yxakgwbm29bv9z68jgy5ixc28zcagydx2h4j2b1fb19
````
