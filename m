From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Multiple buildkite agent support
Date: Tue, 10 Sep 2019 01:54:59 +0000
Message-ID: <68378.rc322523198@nixpkgs.nixlore.dev>
In-Reply-To: <68378.patch.28e8b235f43a@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev> <68378.patch.28e8b235f43a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378#discussion_r322523198
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9248,9 +9248,8 @@ in
>  
>    buck = callPackage ../development/tools/build-managers/buck { };
>  
> -  buildkite-agent = buildkite-agent2;
> -  buildkite-agent2 = callPackage ../development/tools/continuous-integration/buildkite-agent/2.x.nix { };

I'm a fan of providing at least explanatory errors for removed attributes, something like
```nix
{
  buildkite-agent2 =
    throw "buildkite-agent2 is not supported anymore, use buildkite-agent instead";
}
```
