From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/k3s: add initial k3s service
Date: Fri, 17 Apr 2020 07:31:32 +0000
Message-ID: <84783.rc410042825@nixpkgs.nixlore.dev>
In-Reply-To: <84783.patch.589644afefec@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev> <84783.patch.589644afefec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783#discussion_r410042825
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s.nix b/nixos/tests/k3s.nix
> @@ -0,0 +1,80 @@
> [...]
> +      };
> +  };
> +
> +  testScript = ''
> +    start_all()
> +
> +    k3s.wait_for_unit("k3s")
> +    k3s.succeed("sudo k3s kubectl cluster-info")

I don't think `sudo` is required since tests are executed as root.
