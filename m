From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] semver-tool: init at 2.1.0
Date: Sun, 25 Nov 2018 19:21:15 +0000
Message-ID: <51004.rc236086242@nixpkgs.nixlore.dev>
In-Reply-To: <51004.rc236086030@nixpkgs.nixlore.dev>
References: <51004@nixpkgs.nixlore.dev> <51004.rc236086030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51004#discussion_r236086242
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/semver-tool/default.nix b/pkgs/development/tools/misc/semver-tool/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "fsaintjacques";
> +    repo = "semver-tool";
> +    rev = version;
> +    sha256 = "0lpwsa86qb5w6vbnsn892nb3qpxxx9ifxch8pw3ahzx2dqhdgnrr";
> +  };
> +
> +  postPatch = ''
> +    patchShebangs .

Ah, didn't occur to me that build-time bash could be different from runtime. But of course they can (eg if crosscompiling, right?).
