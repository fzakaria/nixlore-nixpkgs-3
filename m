From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Tue, 12 Nov 2019 10:29:29 +0000
Message-ID: <72889.rc345125832@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc343185422@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc343185422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r345125832
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
> @@ -0,0 +1,57 @@
> [...]
> +      enable = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          This option enables a systemd socket unit that listens on the
> +          well-known address used by lorri, a nix-shell replacement for project
> +          development. When a lorri client connects to the socket, systemd
> +          starts the lorri daemon as a service.

I'm not necessarily against this suggestion, but it would be good to know in what way you think it improves on what's currently there.
