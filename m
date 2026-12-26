From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: fix build
Date: Sat, 26 Dec 2026 15:13:59 +0000
Message-ID: <607305.r6515344901@nixpkgs.nixlore.dev>
In-Reply-To: <607305@nixpkgs.nixlore.dev>
References: <607305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607305#pullrequestreview-6515344901
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It build locally and with 

```nix
(iosevka-comfy.comfy.overrideAttrs (old: {
  buildPhase = builtins.replaceStrings
    [ ''--targets ttf::"$pname" --'' ]
    [ ''-- ttf::"$pname"'' ]
    old.buildPhase;
}))
```

I have it working. nixpkgs review gha isn't working for me today, but I'm confident that this PR fixes the problem.

Reviewed-by: patka-123 <patka-123@users.noreply.github.com>
