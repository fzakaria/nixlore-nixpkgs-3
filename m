From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] semver-tool: init at 2.1.0
Date: Sun, 25 Nov 2018 19:21:49 +0000
Message-ID: <51004.rc236086266@nixpkgs.nixlore.dev>
In-Reply-To: <51004.rc236086030@nixpkgs.nixlore.dev>
References: <51004@nixpkgs.nixlore.dev> <51004.rc236086030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51004#discussion_r236086266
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

But then the tests will want to run `src/semver` unpatched, and that won't work, right?
