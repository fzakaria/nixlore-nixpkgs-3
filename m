From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Fri, 06 Sep 2019 11:09:13 +0000
Message-ID: <68193.rc321686260@nixpkgs.nixlore.dev>
In-Reply-To: <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r321686260
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
> @@ -0,0 +1,588 @@
> [...]
> +  for (auto const &v : results) {
> +    list_out << v << Out::sep;
> +  }
> +}
> +
> +bool shouldSort(Context *ctx, Value &v) {
> +  // Some lists should clearly be printed in sorted order, like
> +  // environment.systemPackages.  Some clearly should not, like

Hm, I don't think *any* lists should be sorted. E.g. the order of `environment.systemPackages` matters with respect to file collisions.
