From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a containerd module
Date: Mon, 12 Mar 2018 10:57:02 +0000
Message-ID: <34402.rc173757155@nixpkgs.nixlore.dev>
In-Reply-To: <34402.patch.b7796abe288d@nixpkgs.nixlore.dev>
References: <34402@nixpkgs.nixlore.dev> <34402.patch.b7796abe288d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34402#discussion_r173757155
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +      systemd.services.containerd = {
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig = {
> +          ExecStart = [
> +            ""
> +            ''
> +              ${cfg.package}/bin/containerd \

`cfg.package` does not exists as well.
