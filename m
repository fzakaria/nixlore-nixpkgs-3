From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a programs.podman module
Date: Thu, 28 Nov 2019 13:09:37 +0000
Message-ID: <54925.rc351770894@nixpkgs.nixlore.dev>
In-Reply-To: <54925.patch.510c66aa4d74@nixpkgs.nixlore.dev>
References: <54925@nixpkgs.nixlore.dev> <54925.patch.510c66aa4d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54925#discussion_r351770894
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/podman.nix b/nixos/modules/programs/podman.nix
> @@ -0,0 +1,110 @@
> [...]
> +    programs.podman = {
> +      enable = mkOption {
> +        default = false;
> +        description = ''
> +          Whether to configure podman
> +        '';
> +        type = types.bool;
> +      };

Can `mkEnableOption` be used?

```diff
-enable = mkOption {
-  default = false;
-  description = ''
-    Whether to configure podman
-  '';
-  type = types.bool;
-};
+enable = mkEnableOption "podman";
```
