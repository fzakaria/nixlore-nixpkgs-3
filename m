From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.5.2 -> 0.6.4 (using go 1.6)
Date: Tue, 17 May 2016 15:40:50 +0000
Message-ID: <15521.c219759140@nixpkgs.nixlore.dev>
In-Reply-To: <15521@nixpkgs.nixlore.dev>
References: <15521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15521#issuecomment-219759140
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also wonder if it's time to change the default go compiler in `pkgs/top-level/all-packages.nix`:

``` diff
-goPackages = go15Packages;
+goPackages = go16Packages
```

Doing so would let me remove some ugly hunks of this commit...

Thoughts?
