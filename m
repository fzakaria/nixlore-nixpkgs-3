From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scarab: Add version test
Date: Sun, 29 Sep 2024 07:26:07 +0000
Message-ID: <345209.c2381190493@nixpkgs.nixlore.dev>
In-Reply-To: <345209@nixpkgs.nixlore.dev>
References: <345209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345209#issuecomment-2381190493
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20240929072607.bXyV3uLxMoBIrh7FdttMjWGaBmSWrlKZPSeOo5rgK8c@z>

ngl I'm not too familiar with nix test conventions haha, I'll check later more 

Are we now sorting arguments alphabetically? I thought we sorted them by first usage... I have no idea where this convention is defined though.

We should probably set
```nix
projectFile = "Scarab/Scarab.csproj";
testProjectFile = "Scarab.Tests/Scarab.Tests.csproj";
```
to stop including the unit tests in the release build and also set
```nix
doCheck = true;
``` 
to actually run the unit tests, in a separate commit.
