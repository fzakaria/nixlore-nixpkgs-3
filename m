From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Tue, 12 May 2020 13:12:24 +0000
Message-ID: <87661.rc423720883@nixpkgs.nixlore.dev>
In-Reply-To: <87661.rc423715399@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev> <87661.rc423715399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#discussion_r423720883
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-sandbox.nix b/nixos/modules/security/systemd-sandbox.nix
> @@ -0,0 +1,69 @@
> [...]
> +          another value to allow service-specific access.
> +
> +          0 is no confinement at all.
> +          1 is basic sandboxing, probably not breaking anything.
> +          2 is the highest amount of sandboxing this module supports right now.
> +        '';
> +        default = 0;
> +        type = enum [ 0 1 2 ];

Thanks, that makes sense. I will play with it in VM.
