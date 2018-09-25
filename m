From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autojump: new program.autojump.enable flag to automatically load autojump
Date: Tue, 25 Sep 2018 18:12:10 +0000
Message-ID: <47334.rc220299460@nixpkgs.nixlore.dev>
In-Reply-To: <47334.rc220293550@nixpkgs.nixlore.dev>
References: <47334@nixpkgs.nixlore.dev> <47334.rc220293550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47334#discussion_r220299460
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/autojump.nix b/nixos/modules/programs/autojump.nix
> @@ -0,0 +1,33 @@
> [...]
> +    };
> +  }; 
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +    environment.pathsToLink = [ "/share/autojump" ];
> +  };

Indeed... Will fix that asap
