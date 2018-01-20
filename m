From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Sat, 20 Jan 2018 14:09:09 +0000
Message-ID: <33673.r90304489@nixpkgs.nixlore.dev>
In-Reply-To: <33673@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#pullrequestreview-90304489
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think it is good to have a separate derivation for the kernel config, and having a new top level item for Jupyter. However, instead of making it a derivation that needs to be overriden, I suggest making `jupyter` a function:
```
kernelDefinitions: { the, other, args }: derivation
```
