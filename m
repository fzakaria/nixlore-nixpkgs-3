From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Sun, 05 Jul 2026 09:56:27 +0000
Message-ID: <513841.rc3524658569@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.b469a5245ae1@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.b469a5245ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3524658569
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260705095627.Rq3HtDYoV2R_FTbJ2JTkx3k8OpD_H1s-LzKIyDn9LUM@z>

> diff --git a/pkgs/by-name/fa/fastflowlm/package.nix b/pkgs/by-name/fa/fastflowlm/package.nix

```suggestion
  env.NIX_LDFLAGS = toString [
    "-L${lib.getLib tokenizers-cpp.tokenizers-c}/lib"
    "-ltokenizers_c"
  ];
```
