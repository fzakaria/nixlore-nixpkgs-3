From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sycl-info: init at unstable-2019-11-19
Date: Fri, 21 Feb 2020 04:56:32 +0000
Message-ID: <73723.rc382397493@nixpkgs.nixlore.dev>
In-Reply-To: <73723.patch.db83d81b08d8@nixpkgs.nixlore.dev>
References: <73723@nixpkgs.nixlore.dev> <73723.patch.db83d81b08d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73723#discussion_r382397493
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lyra/default.nix b/pkgs/development/libraries/lyra/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "1wcwsmg41bmjir6pjrjxrwccqj25d9068ifi9m6xz6q3fhaq6s81";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja ];
> +
> +  enableParallelBuilding = true;
> +
> +  patchPhase = "sed -i s#/usr#$out#g meson.build";

patchPhase does a lot of work, better to use the pre/post hooks
```suggestion
  postPatch = "sed -i s#/usr#$out#g meson.build";
```
