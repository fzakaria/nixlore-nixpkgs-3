From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rfc htpdate
Date: Thu, 22 Sep 2016 12:10:28 +0000
Message-ID: <18818.rc80026360@nixpkgs.nixlore.dev>
In-Reply-To: <18818.patch.e23cc550b32a@nixpkgs.nixlore.dev>
References: <18818@nixpkgs.nixlore.dev> <18818.patch.e23cc550b32a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18818#discussion_r80026360
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/htpdate.nix b/nixos/modules/services/networking/htpdate.nix
> @@ -0,0 +1,80 @@
> [...]
> +        default = false;
> +        description = ''
> +          Enable htpdate daemon.
> +        '';
> +      };
> +
> +      extraOptions = mkOption {
> +        type = types.string;

`types.str` is more appropriate for plain strings, `string` has potentially surprising merge semantics and is deprecated.
