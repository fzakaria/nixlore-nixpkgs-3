From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Wed, 24 May 2017 13:53:48 +0000
Message-ID: <25426.rc118258197@nixpkgs.nixlore.dev>
In-Reply-To: <25426.patch.ecadf4cb631f@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev> <25426.patch.ecadf4cb631f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#discussion_r118258197
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kubernetes/rbac.nix b/nixos/tests/kubernetes/rbac.nix
> @@ -0,0 +1,206 @@
> [...]
> +        mkMerge [
> +          {
> +            virtualisation.memorySize = 768;
> +            virtualisation.diskSize = 4096;
> +            networking.interfaces.eth1.ip4 = mkForce [{address = servers.master; prefixLength = 24;}];
> +            networking.primaryIPAddress = mkForce servers.master;
> +            services.kubernetes.apiserver.authorizationMode = mkForce ["ABAC" "RBAC"];
> +            services.kubernetes.apiserver.authorizationPolicy = mkForce [

If "RBAC" is enable the last two rules should be automatically omitted.
