From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.3.7 -> 1.4.0
Date: Sun, 25 Aug 2019 13:34:02 +0000
Message-ID: <67414.c524630894@nixpkgs.nixlore.dev>
In-Reply-To: <67414@nixpkgs.nixlore.dev>
References: <67414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67414#issuecomment-524630894
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it tries to build the Linux libre kernel as a dependency and that fails :laughing: 

```
builder for '/nix/store/jbvqzqvd22isirck7wsy441wxhfry263-linux-4.19.67-libre-src.drv' failed with exit code 1; last 10 log lines:
```

So it's not a blocker for this PR but we should fix `linuxPackages-libre.kernel` or mark it as broken.
