From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] ns-3: init at 28.0
Date: Tue, 07 Nov 2017 10:46:06 +0000
Message-ID: <31346.rc149330427@nixpkgs.nixlore.dev>
In-Reply-To: <31346.patch.863c2908f2a8@nixpkgs.nixlore.dev>
References: <31346@nixpkgs.nixlore.dev> <31346.patch.863c2908f2a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31346#discussion_r149330427
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/networking/ns3/default.nix b/pkgs/development/libraries/science/networking/ns3/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +, withManual ? false
> +, withGsl ? false
> +
> +# --enable-examples
> +, withExamples ? false
> +
> +# --enable-tests
> +, withTests ? true

I would not make testing optional here. This is done by hydra, so most people will not care.
