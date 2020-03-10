From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ats-format: Unbreak by disabling manpage generation
Date: Tue, 10 Mar 2020 09:24:05 +0000
Message-ID: <82226.rc390183269@nixpkgs.nixlore.dev>
In-Reply-To: <82226@nixpkgs.nixlore.dev>
References: <82226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82226#discussion_r390183269
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/ats-format.patch b/pkgs/development/haskell-modules/patches/ats-format.patch
> @@ -0,0 +1,21 @@
> +diff --git a/Setup.hs b/Setup.hs

In general, we try to not carry around patches in nixpkgs unless absolutely necessary.

Would it be possible to instead get this fixed upstream?  (Possibly by adding a flag to disable manpage creation?)

Or, maybe you could just delete the `Setup.hs` file at the apropriate location, so the default one is used.

Also, what error are you getting when `Setup configure` is running?  Maybe you just need to create a `man` directory for it to use?
