From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Mon, 13 Jun 2016 16:21:13 +0000
Message-ID: <16017.c225632198@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-225632198
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman do you see anything that can we can do to make `goDeps` better? We can change the format but I thought that having `fromJSON` in Nix makes it almost first class citizen? It also easier to automate things when you can use JSON. As I said I wasn't sure with the exact structure of `goDeps` and I can refactor it if we can find better format.
We can reuse duplicated dependencies with `goDeps.include` like I did initialy. I think it's more about the discussion if we want to be sure we build the exact same package that was approved by upstream (https://github.com/NixOS/nixpkgs/pull/16172#issuecomment-225437289).
On the other hand it looks like `goPackages` got leaner overall (PR diff +3,822 −4,509) and give us _better structure_, more space for package metadata and it looks like it should be a lot easier to found package maintainers now.
I'm really open for any improvements as it all was made for better packaging in mind.
