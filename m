From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 14 Jan 2017 20:34:31 +0000
Message-ID: <21243.rc96123869@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96123869
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> [...]
> +corresponds to the result of the evaluation of the previous stages of
> +Nixpkgs, it does not contain any of the packages added by the current
> +overlay nor any of the following overlays.  This set is used in to override
> +existing packages, either by changing their dependencies or their
> +recipes.</para>
> +
> +<para>The value returned by this function should be a set similar to
> +<filename>pkgs/top-level/all-packages.nix</filename>, which contains either

I believe an overlay can both add new packages and override existing packages. If so, `either` is not appropriate here. I would say something along the lines of
```
which contains overridden and/or new packages.
```
