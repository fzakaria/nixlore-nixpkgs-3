From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sat, 21 Sep 2019 10:56:07 +0000
Message-ID: <69175.rc326856133@nixpkgs.nixlore.dev>
In-Reply-To: <69175.patch.ff4d63002488@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.patch.ff4d63002488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r326856133
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/lokinet/default.nix b/pkgs/applications/networking/p2p/lokinet/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "loki-project";
> +    repo = "loki-network";
> +    rev = "v${version}";
> +    sha256 = "0vjbpmn91sqw46gdqhfl5xmvnirbl2psbf0s30jxj7b71fkns9xh";
> +  };
> +
> +  enableParallelBuilding = true;

Already implied by using `cmake` so you can remove this line.
