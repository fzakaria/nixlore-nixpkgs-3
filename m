From: "nspin" <nspin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: exclude all makeScope attributes from splicedPackagesWithXorg
Date: Mon, 16 Sep 2019 09:25:35 +0000
Message-ID: <68525.c531702318@nixpkgs.nixlore.dev>
In-Reply-To: <68525@nixpkgs.nixlore.dev>
References: <68525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68525#issuecomment-531702318
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good call. That change could be taken a step further. What do you think about:
```nix
{ # ...
         newScope = scope: newScope (rawSet // scope); 
         callPackage = newScope self; 
} # ...
```
