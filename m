From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide get rid of go 1.12
Date: Sun, 26 Apr 2020 17:33:27 +0000
Message-ID: <83253.c619591452@nixpkgs.nixlore.dev>
In-Reply-To: <83253@nixpkgs.nixlore.dev>
References: <83253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83253#issuecomment-619591452
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see go_1_11 in aliases.nix, so it seems like it's unlikely to be needed? 

There isn't really a likelihood of something needing an alias or a `throw`, it's pretty definite if something is renamed or either removed. For the end-user, having something like

```
buildGo112Package = throw "buildGo112Package has been removed from nixpkgs.";
```

is slightly more helpful than an attribute just not existing.
