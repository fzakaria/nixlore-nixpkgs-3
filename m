From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rfc htpdate
Date: Wed, 21 Sep 2016 17:53:33 +0000
Message-ID: <18818.rc79893415@nixpkgs.nixlore.dev>
In-Reply-To: <18818.patch.e23cc550b32a@nixpkgs.nixlore.dev>
References: <18818@nixpkgs.nixlore.dev> <18818.patch.e23cc550b32a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18818#discussion_r79893415
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/htpdate.nix b/nixos/modules/services/networking/htpdate.nix
> @@ -0,0 +1,83 @@
> [...]
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    # Make tools such as htpdate available in the system path
> +    environment.systemPackages = [ htpdate ];

Is it necessary to make the package available to the user? It's generally better to put as little as possible there. Of course it's justified if the tool is expected to be called by the user (for example to control the daemon)
