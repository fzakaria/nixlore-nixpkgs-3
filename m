From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/authentik: init module, nixosTests/authentik: init tests
Date: Tue, 28 Oct 2025 17:32:27 +0000
Message-ID: <456491.rc2470445652@nixpkgs.nixlore.dev>
In-Reply-To: <456491.patch.18b61d8e8ece@nixpkgs.nixlore.dev>
References: <456491@nixpkgs.nixlore.dev> <456491.patch.18b61d8e8ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456491#discussion_r2470445652
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251028173227.cmAylZWEVAaWLVfHlKi92POq7vXwDHEJ1J0VlaAHR6Y@z>

> diff --git a/nixos/modules/services/security/authentik.nix b/nixos/modules/services/security/authentik.nix
> @@ -0,0 +1,306 @@
> [...]
> +      inherit after;
> +      wantedBy = [ "multi-user.target" ];
> +      environment = cfg.environment // cfg.worker.environment;
> +      serviceConfig = commonServiceConfig // {
> +        ExecStart = startupScript [ "worker" ] cfg.package "worker";
> +        EnvironmentFile = cfg.environmentFile;
> +      };
> +    };

With the default configuration, running the server and worker in the same netns will potentially cause crashes because the worker and server both listen on ports 9000 and 9300 for HTTP requests (healthchecks only for the worker) and metrics.
