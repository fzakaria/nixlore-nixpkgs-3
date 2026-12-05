From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-gsl: enable strictDeps, __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 13:23:15 +0000
Message-ID: <595412.rc4811173441@nixpkgs.nixlore.dev>
In-Reply-To: <595412.patch.3bc3e82dc9a5@nixpkgs.nixlore.dev>
References: <595412@nixpkgs.nixlore.dev> <595412.patch.3bc3e82dc9a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595412#discussion_r4811173441
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205132315.a8QJ6wbt_1wZYRc2WF2FEzaaRc1Q_80xfwIjJpW2M84@z>

> diff --git a/pkgs/by-name/mi/microsoft-gsl/package.nix b/pkgs/by-name/mi/microsoft-gsl/package.nix

We can move gtest out of generic `buildInputs`:

```
  checkInputs = [ gtest ];

  cmakeFlags = [
    (lib.cmakeBool "GSL_TEST" finalAttrs.finalPackage.doCheck)
  ];
```
