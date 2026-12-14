From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athens: 0.19.2 -> 0.20.0
Date: Mon, 14 Dec 2026 09:15:09 +0000
Message-ID: <601250.c7693464138@nixpkgs.nixlore.dev>
In-Reply-To: <601250@nixpkgs.nixlore.dev>
References: <601250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601250#issuecomment-7693464138
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Green `nixpkgs-review` here is misleading - the old `src` still has the 0.19.2 hash. E.g. check the upstream diff

```bash
ls "$(nix-build -A athens.src --no-out-link)/pkg/godl"
```

@jon-garmilla-dev , also I'd suggest you run `nix-build -A athens.src.src --check --no-out-link` to check mismatch in the derivation.
Given that go deps have changed, `vendorHash` must change as well.
