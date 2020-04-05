From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: init at 1.17.3+k3s1
Date: Sun, 05 Apr 2020 17:51:32 +0000
Message-ID: <84325.rc403735088@nixpkgs.nixlore.dev>
In-Reply-To: <84325.rc403735005@nixpkgs.nixlore.dev>
References: <84325@nixpkgs.nixlore.dev> <84325.rc403735005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84325#discussion_r403735088
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -0,0 +1,233 @@
> [...]
> +
> +    goPackagePath = "github.com/rancher/k3s";
> +
> +    src = k3sRepo;
> +
> +    patches = [ ./patches/00-k3s.patch ];
> +
> +    nativeBuildInputs = [ pkgconfig autoPatchelfHook breakpointHook ];

in fact, the aarch64 build failed, and was stuck in a breakpointHook :-/
