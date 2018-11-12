From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetLogo: init 6.0.4
Date: Mon, 12 Nov 2018 07:19:24 +0000
Message-ID: <49376.rc232552597@nixpkgs.nixlore.dev>
In-Reply-To: <49376.rc232465774@nixpkgs.nixlore.dev>
References: <49376@nixpkgs.nixlore.dev> <49376.rc232465774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49376#discussion_r232552597
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/netlogo/default.nix b/pkgs/applications/science/misc/netlogo/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://ccl.northwestern.edu/netlogo/6.0.4/NetLogo-6.0.4-64.tgz";
> +    sha256 = "0dcd9df4dfb218826a74f9df42163fa588908a1dfe58864106936f8dfb76acec";
> +  };
> +
> +
> +  buildInputs = [ makeWrapper ];

Yeah, I wasn't sure about that. AFAIK there are examples of `makeWrapper` being in `buildInputs` as well in nixpkgs. Nevertheless, I'll change it!
