From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ofp: init at 2.0.0
Date: Tue, 03 Jan 2017 16:34:45 +0000
Message-ID: <21603.rc94436190@nixpkgs.nixlore.dev>
In-Reply-To: <21603.patch.f3e2feb057e4@nixpkgs.nixlore.dev>
References: <21603@nixpkgs.nixlore.dev> <21603.patch.f3e2feb057e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21603#discussion_r94436190
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ofp/default.nix b/pkgs/os-specific/linux/ofp/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "OpenFastPath";
> +    repo = "ofp";
> +    rev = "${version}";
> +    sha256 = "05902593fycgkwzk5g7wzgk0k40nrrgybplkdka3rqnlj6aydhqf";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ pkgconfig openssl libpcap odp-dpdk dpdk ];

pkgconfig should be a nativeBuildInput.
