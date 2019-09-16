From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Mon, 16 Sep 2019 17:38:43 +0000
Message-ID: <68193.rc324799698@nixpkgs.nixlore.dev>
In-Reply-To: <68193.rc322645917@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.rc322645917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r324799698
X-GitHub-Login: chkno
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

I don't think it matters.  As long as one or the other of them is a std::string, I get an operator== that looks at content rather than pointer equality.  I picked casting the constant over casting the dynamic thing in hopes that the compiler would have a better chance at optimizing away any runtime cost.

But, I don't think this matters, so I switched it as you suggested.
