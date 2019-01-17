From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 07:46:18 +0000
Message-ID: <48637.rc248565320@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248553061@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248553061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248565320
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/tumbler.nix b/nixos/modules/services/desktops/tumbler.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [
> +      tumbler

Yeah, then that would be [added](https://github.com/NixOS/nixpkgs/blob/2bbb623c19758ecf03d2db20339e4bfb1df90531/nixos/modules/programs/environment.nix#L41) to the environment variable, so the config file is probably the reason for being in `systemPackages`.
