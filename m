From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Tue, 05 Mar 2019 03:11:00 +0000
Message-ID: <56227.c469519028@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-469519028
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil the idea is like this
```
useOptions = {
   ...
};
options = {
  ...
  use = mapAttrs useToOption useOptions;
};
evalConfig = ... options;
useDefinitions = builtins.intersectAttrs evalConfig.config.use useOptions;
# final result is built from useDefinitions and evalConfig.config.use
```
so `mkUse` can have `extra` field, but it is removed by `useToOption` function.
