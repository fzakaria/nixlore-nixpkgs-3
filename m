From: "BrianHicks" <BrianHicks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages does not properly install aeson
Date: Thu, 29 Nov 2018 13:29:48 +0000
Message-ID: <51227.c442833761@nixpkgs.nixlore.dev>
In-Reply-To: <51227@nixpkgs.nixlore.dev>
References: <51227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51227#issuecomment-442833761
X-GitHub-Login: BrianHicks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oddly, the same thing, including the store path being identical:

```
$ nix-shell -p "haskellPackages.aeson" --run "ghc-pkg list aeson"
/nix/store/23r8bnwv1bmzs4rcbjjjqyj9694hb2kr-ghc-8.4.3-with-packages/lib/ghc-8.4.3/package.conf.d
    (no packages)
```

makes me think the problem is elsewhere maybe? Where would you recommend I look?
