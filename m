From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: init at 0.2.0
Date: Sun, 22 Oct 2017 16:26:28 +0000
Message-ID: <30411.rc146136573@nixpkgs.nixlore.dev>
In-Reply-To: <30411.patch.041ddcbcf87e@nixpkgs.nixlore.dev>
References: <30411@nixpkgs.nixlore.dev> <30411.patch.041ddcbcf87e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30411#discussion_r146136573
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-annex-adapter/default.nix b/pkgs/development/python-modules/git-annex-adapter/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "1hbw8651amjskakvs1wv2msd1wryrq0vpryvbispg5267rs8q7hp";
> +  };
> +
> +  nativeBuildInputs = [
> +    eject # `rev` is needed in tests/test_process.py
> +  ];
> +
> +  propagatedBuildInputs = [ pygit2 gitMinimal git-annex ];

Programs like `git` won't be available during runtime. The proper solution is to patch the source code and hardcode references to `git`.
