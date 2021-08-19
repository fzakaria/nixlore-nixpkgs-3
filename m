From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Thu, 19 Aug 2021 05:50:46 +0000
Message-ID: <76233.c901629831@nixpkgs.nixlore.dev>
In-Reply-To: <76233@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#issuecomment-901629831
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>         preferLocalBuild = true;
>         allowSubstitutes = false;
> ```
>
> [...]
>
> Right now these options are not set for `cudatoolkit` nor for any other NVIDIA packages. Is there any reason they are not set? Why don't we start with them?

Hydra still builds derivations with these options and IIRC the standard model is to just expose the Nix store. As you say, this probably requires filtering in whatever http interface is used for Hydra. But also Hydra itself needs to provide some filtering, so that build logs can be accessed, but build artifacts can't (to avoid redistribution).

I think the solution starts with someone adding such filters to Hydra. I think ideally we'd not rely on a name filter, but an additional attribute (e.g. `dontRedistribute`).
