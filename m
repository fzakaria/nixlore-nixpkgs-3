From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Duplicate overlaying unless stdenvOverrides comes last
Date: Tue, 30 Jan 2018 07:47:14 +0000
Message-ID: <34332.r92465377@nixpkgs.nixlore.dev>
In-Reply-To: <34332@nixpkgs.nixlore.dev>
References: <34332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34332#pullrequestreview-92465377
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/NixOS/nixpkgs/issues/34086#issuecomment-360991748:
> Possibly stdenvOverrides should always be at the end of overlays list in stage.nix. If it is only used to bring packages forward, this could be valid as previous packages will already have the overlays applied to them. I don't know if this is correct, but I'll submit a pull request.

If this work, this means that stdenvOverrides do not take into account the previous overlays applied in the `super` stages, which in it-self should probably be considered as a bug.

Also, do we want to even apply overlays to stdenv packages? From my understanding, doing so implies that we would be recompiling everything.

I will approve this commit as this work-around an issue, but be aware that this should not be the definitive solution.

The best solution would be to move stdenvOverrides into all-packages.nix  The fact that we override the previous stages should also move to Nixpkgs, by making stages as a form of nesting.
```nix
{
  stdenvLinux = {
    prevStage = {
      prevStage = {
      };
    };
  }
}
```

Reviewed-by: nbp <nbp@users.noreply.github.com>
