From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jellyfin-mpv-shim: init at 1.4.1
Date: Tue, 10 Mar 2020 17:07:34 +0000
Message-ID: <81817.rc390472616@nixpkgs.nixlore.dev>
In-Reply-To: <81817.patch.cd39e297eadf@nixpkgs.nixlore.dev>
References: <81817@nixpkgs.nixlore.dev> <81817.patch.cd39e297eadf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81817#discussion_r390472616
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "iwalton3";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0bii85b08fa6sj57x9l8z5rhwlrz36mhf7nck950wzxfgkid2fdv";
> +  };
> +
> +  checkPhase = ''
> +    # error: [Errno 13] Permission denied: '/homeless-shelter'

comments should try to stay outside of hooks. changing a comment inside of code will cause a rebuild.
```suggestion
  # error: [Errno 13] Permission denied: '/homeless-shelter'
  checkPhase = ''
```
