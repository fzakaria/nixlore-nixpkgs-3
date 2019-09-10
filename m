From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Tue, 10 Sep 2019 09:38:58 +0000
Message-ID: <68193.rc322645917@nixpkgs.nixlore.dev>
In-Reply-To: <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r322645917
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
> @@ -0,0 +1,599 @@
> [...]
> +        return false;
> +    }
> +    try {
> +        Value evaluated_type = evaluateValue(ctx, actual_type->value);
> +        if (evaluated_type.type != tString) {
> +            return false;
> +        }
> +        return evaluated_type.string.s == static_cast<std::string>("option");

Shouldn't this be `std::string(evaluated_type.string.s) == "option"`?
