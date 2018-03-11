From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a containerd module
Date: Sun, 11 Mar 2018 14:28:34 +0000
Message-ID: <34402.rc173656588@nixpkgs.nixlore.dev>
In-Reply-To: <34402.rc173549158@nixpkgs.nixlore.dev>
References: <34402@nixpkgs.nixlore.dev> <34402.rc173549158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34402#discussion_r173656588
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
> @@ -0,0 +1,84 @@
> [...]
> +        wantedBy = [ "multi-user.target" ];
> +        environment = proxy_env;
> +        serviceConfig = {
> +          ExecStart = [
> +            ""
> +            ''
> +              ${cfg.package}/bin/containerd \
> +                ${cfg.extraOptions}

:thinking: :stuck_out_tongue_closed_eyes:
