From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fail2ban-dashboard: init at 0.6.5, add service module
Date: Tue, 08 Sep 2026 15:04:00 +0000
Message-ID: <429780.rc3959318876@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r3959318876
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260908150400.uNgja5ilOxk4Vp0J-iFsiWTKuXajo9zFkMRQ5bYAclM@z>

> diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
> @@ -0,0 +1,100 @@
> [...]
> +      package = lib.mkPackageOption pkgs "fail2ban-dashboard" { };
> +
> +      port = lib.mkOption {
> +        type = lib.types.port;
> +        description = "The port to listen on";
> +        default = 3000;
> +        example = 3001;
> +      };

```suggestion
      authPasswordFile = lib.mkOption {
        type = lib.types.nullOr lib.types.path;
        default = null;
        description = ''
          Path to a file containing the password used for HTTP basic
          authentication.

          This is preferred over setting
          `services.fail2ban-dashboard.settings.auth-password` directly,
          since that would leave the password world-readable in the Nix
          store.
        '';
      };

      settings = lib.mkOption {
        default = { };
        description = ''
          Configuration for fail2ban-dashboard, written to a TOML
          configuration file. Refer to the upstream documentation for the
          available options:
          <https://github.com/webishdev/fail2ban-dashboard#configuration-file>.
        '';
        example = {
          address = ":5000";
          metrics = true;
        };
        type = lib.types.submodule {
          freeformType = settingsFormat.type;

          options = {
            address = lib.mkOption {
              type = lib.types.str;
              default = "127.0.0.1:3000";
              example = ":5000";
              description = "Address to serve the dashboard on.";
            };

            auth-user = lib.mkOption {
              type = lib.types.str;
              default = "";
              example = "admin";
              description = ''
                Username for HTTP basic authentication. Leave empty to
                disable basic authentication.
              '';
            };

            metrics = lib.mkOption {
              type = lib.types.bool;
              default = false;
              description = "Whether to expose a Prometheus metrics endpoint.";
            };

            metrics-address = lib.mkOption {
              type = lib.types.str;
              default = "127.0.0.1:9100";
              description = "Address to expose the metrics endpoint on.";
            };
          };
        };
      };
```
