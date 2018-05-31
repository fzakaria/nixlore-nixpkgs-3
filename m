From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Thu, 31 May 2018 08:30:49 +0000
Message-ID: <41261.rc192024401@nixpkgs.nixlore.dev>
In-Reply-To: <41261.rc191991033@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev> <41261.rc191991033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#discussion_r192024401
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mininet.nix b/nixos/modules/programs/mininet.nix
> @@ -0,0 +1,33 @@
> [...]
> +      Whether to enable mininet.
> +    '';
> +
> +  config = mkIf cfg.enable {
> +
> +    virtualisation.vswitch.enable = true;
> +
> +    environment.systemPackages = with pkgs; [

Here is where they mount the network namespace https://github.com/teto/mininet/blob/9a069563e1f4fb5b544249a05fe5557416183827/mnexec.c#L129, I am not sure how PATH behave wit namespaces. Commands are run by this same mnexec binary so I believe wrapping it should work. Will try this evening.
