From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: add hoogleLocal
Date: Mon, 12 Dec 2016 13:31:11 +0000
Message-ID: <21002.c266431343@nixpkgs.nixlore.dev>
In-Reply-To: <21002@nixpkgs.nixlore.dev>
References: <21002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21002#issuecomment-266431343
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I changed the implementation to

```nix
let hoogleLocal = { packages ? [] }: self.callPackage ./hoogle.nix { inherit packages; };
```

That way it can be overwritten without `overrideCabal`.
