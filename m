From: "nspin" <nspin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: exclude all makeScope attributes from splicedPackagesWithXorg
Date: Mon, 16 Sep 2019 10:35:27 +0000
Message-ID: <68525.c531723186@nixpkgs.nixlore.dev>
In-Reply-To: <68525@nixpkgs.nixlore.dev>
References: <68525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68525#issuecomment-531723186
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or even further. I'm not suggesting that the following extension is appropriate, but it's a thought worth sharing:
```nix
{ # ...
         newScope = scope: newScope (rawScope // rawScope.protected or {} // scope); 
         callPackage = newScope (self // rawScope.protected or {} // rawScope.private or {}); 
} # ...
```
