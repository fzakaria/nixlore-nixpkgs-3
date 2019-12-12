From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edbrowse: 3.7.4 -> 3.7.6
Date: Thu, 12 Dec 2019 17:25:55 +0000
Message-ID: <75087.rc357272982@nixpkgs.nixlore.dev>
In-Reply-To: <75087.patch.d4966371e874@nixpkgs.nixlore.dev>
References: <75087@nixpkgs.nixlore.dev> <75087.patch.d4966371e874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75087#discussion_r357272982
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/edbrowse/default.nix b/pkgs/applications/editors/edbrowse/default.nix
> @@ -1,26 +1,11 @@
> [...]
> -    # Fix build against recent libcurl
> -    (fetchpatch {
> -      url = https://github.com/CMB/edbrowse/commit/5d2b9e21fdf019f461ebe62738d615428d5db963.diff;
> -      sha256 = "167q8n0syj3iv6lxrbpv4kvb63j4byj4qxrxayy08bah3pss3gky";
> -    })
> -  ];
> -
> -  postPatch = ''

The patch was not needed anymore, but on the other hand this `postPatch` shell hook is still needed for the build to succeed.

Even if no patches are explicitly given, the postPatch hook runs as part of [the patch phase](https://nixos.org/nixpkgs/manual/#ssec-patch-phase) of a standard nix build.
