From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jujutsu: init
Date: Wed, 16 Dec 2026 20:28:26 +0000
Message-ID: <537239.rc4952728441@nixpkgs.nixlore.dev>
In-Reply-To: <537239.rc4826128545@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev> <537239.rc4826128545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239#discussion_r4952728441
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/jujutsu.nix b/nixos/modules/programs/jujutsu.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    package = mkPackageOption pkgs "jujutsu" { };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = versionAtLeast "0.43.0" cfg.package.version;

I've dropped the assertion, as 26.05 will be EoL very soon anyway and 26.11 has it
