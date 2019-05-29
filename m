From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: 0.0.1pre52_6905a4d -> 0.2.0
Date: Wed, 29 May 2019 20:24:20 +0000
Message-ID: <62213.rc288752154@nixpkgs.nixlore.dev>
In-Reply-To: <62213.patch.5c743b86a51f@nixpkgs.nixlore.dev>
References: <62213@nixpkgs.nixlore.dev> <62213.patch.5c743b86a51f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62213#discussion_r288752154
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/conmon/default.nix b/pkgs/applications/virtualization/conmon/default.nix
> @@ -0,0 +1,39 @@
> +{ flavor ? ""

Why are `flavor` and `ldflags` necessary? In particular, `flavor` is used to suffix the binary name, but unless you want to do something like "build 2 copies of `conmon` and put them both in `PATH` through `nix-env` without a conflict" -- which seems like a weird use case, IMO -- I don't see why you would want this. Generally if you want to change stuff like this you'd just do an `override`. I may not be understanding the use case here.
