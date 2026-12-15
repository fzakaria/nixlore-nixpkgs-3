From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildEnv: enable strictDeps
Date: Tue, 15 Dec 2026 04:46:39 +0000
Message-ID: <555734.c7723856655@nixpkgs.nixlore.dev>
In-Reply-To: <555734@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734#issuecomment-7723856655
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm only suggesting that this part be removed entirely in the part that I maintained, since it only uses `strictDeps` and there's no other reason to use `derivationArgs` here:

```nix
  derivationArgs = {
    inherit src;
    strictDeps = true;
  };
```

If you don't want to that's perfectly fine. Just something that I might cleanup later if I ever have to update it manually.
