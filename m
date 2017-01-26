From: "themoritz" <themoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.stack: enableSharedExecutables = false;
Date: Thu, 26 Jan 2017 09:06:42 +0000
Message-ID: <20133.c275339276@nixpkgs.nixlore.dev>
In-Reply-To: <20133@nixpkgs.nixlore.dev>
References: <20133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20133#issuecomment-275339276
X-GitHub-Login: themoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I install `haskellPackages.stack`, I get a dynamically linked executable and with it the slow startup times.

@anderspapitto Do you know what I need to do to get a statically linked one via nix? (ATM I'm manually downloading the statically linked executable from the stack github release page.)

Edit:
```shell
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03pre99414.b2b32ea"
```
