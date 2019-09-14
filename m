From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Sat, 14 Sep 2019 14:24:06 +0000
Message-ID: <68193.rc324426006@nixpkgs.nixlore.dev>
In-Reply-To: <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r324426006
X-GitHub-Login: nbp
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

To be used by other tools without the need of other tools to filter it out.
I guess this can be remove.
