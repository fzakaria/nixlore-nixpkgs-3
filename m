From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctrtool: init at 0.15
Date: Tue, 26 Feb 2019 12:16:11 +0000
Message-ID: <56402.rc260257906@nixpkgs.nixlore.dev>
In-Reply-To: <56402.patch.006d4b0c5446@nixpkgs.nixlore.dev>
References: <56402@nixpkgs.nixlore.dev> <56402.patch.006d4b0c5446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56402#discussion_r260257906
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/ctrtool/default.nix b/pkgs/tools/archivers/ctrtool/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "profi200";
> +    repo   = "Project_CTR";
> +    rev    = "${version}";
> +    sha256 = "1l6z05x18s1crvb283yvynlwsrpa1pdx1nbijp99plw06p88h4va";
> +  };
> +
> +  preConfigure = "cd ctrtool";

I *believe* you can specify `sourceRoot = "ctrtool";` instead of using `preConfigure` here.
