From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Mon, 16 Sep 2019 17:39:27 +0000
Message-ID: <68193.rc324800037@nixpkgs.nixlore.dev>
In-Reply-To: <68193.rc324426006@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.rc324426006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r324800037
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
> @@ -0,0 +1,599 @@
> [...]
> +    out << "\n";
> +}
> +
> +void printListing(Out & out, Value * v)
> +{
> +    // Print this header on stderr rather than stdout because the old shell script
> +    // implementation did.  I don't know why.
> +    std::cerr << "This attribute set contains:\n";

By "I guess this can be removed." - do you mean removing this header entirely, or removing the special stderr-nature of it?

I think you meant the special stderr-treatment can be removed, so I did that.
