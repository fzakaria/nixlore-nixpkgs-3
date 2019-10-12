From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sat, 12 Oct 2019 21:11:32 +0000
Message-ID: <69175.rc334253587@nixpkgs.nixlore.dev>
In-Reply-To: <69175.patch.e1fcb81f2c3a@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.patch.e1fcb81f2c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r334253587
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,219 @@
> [...]
> +          DynamicUser = true;
> +          StateDirectory = "lokinet";
> +          AmbientCapabilities = [ "cap_net_admin" "cap_net_bind_service=+eip" ];
> +          ExecStart = "${pkgs.lokinet}/bin/lokinet";
> +        };
> +      };
> +
> +      tmpfiles.rules = [

As mentioned above you will no longer require `tmpfiles` when you apply the above suggested code.
