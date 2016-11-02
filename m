From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsftpd service: add extraConfig option, set anon_root
Date: Wed, 02 Nov 2016 00:33:12 +0000
Message-ID: <20069.rc86054449@nixpkgs.nixlore.dev>
In-Reply-To: <20069.patch.4bbf83b74713@nixpkgs.nixlore.dev>
References: <20069@nixpkgs.nixlore.dev> <20069.patch.4bbf83b74713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20069#discussion_r86054449
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vsftpd.nix b/nixos/modules/services/networking/vsftpd.nix
> @@ -163,6 +167,13 @@ in
>          description = "Anonymous write umask.";
>        };
>  
> +      extraConfig = mkOption {
> +        type = types.string;

`types.string` is deprecated. `types.str` is preferred for string values, but I think `types.lines` might be more appropriate here.
