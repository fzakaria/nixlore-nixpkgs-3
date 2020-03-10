From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jellyfin-mpv-shim: init at 1.4.1
Date: Tue, 10 Mar 2020 17:08:12 +0000
Message-ID: <81817.rc390473043@nixpkgs.nixlore.dev>
In-Reply-To: <81817.patch.cd39e297eadf@nixpkgs.nixlore.dev>
References: <81817@nixpkgs.nixlore.dev> <81817.patch.cd39e297eadf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81817#discussion_r390473043
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "iwalton3";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0bii85b08fa6sj57x9l8z5rhwlrz36mhf7nck950wzxfgkid2fdv";
> +  };
> +
> +  checkPhase = ''

alos, this will overwrite the normal checkPhase, so no tests are actually being ran
```suggestion
  preCheck = ''
```
