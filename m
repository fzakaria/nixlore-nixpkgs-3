From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion when using allowUnfree
Date: Fri, 24 Mar 2017 10:52:22 +0000
Message-ID: <24251.c288991327@nixpkgs.nixlore.dev>
In-Reply-To: <24251@nixpkgs.nixlore.dev>
References: <24251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24251#issuecomment-288991327
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
lib.mkMerge [["nouveau"] (lib.mkIf config.nixpkgs.config.allowUnfree ["nvidia"])]
```
?

EDIT: maybe switch the order so nvidia is preferred if `allowUnfree`
