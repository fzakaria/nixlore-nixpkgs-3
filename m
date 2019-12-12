From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Thu, 12 Dec 2019 11:30:37 +0000
Message-ID: <75103.rc357095386@nixpkgs.nixlore.dev>
In-Reply-To: <75103.patch.25503db8e845@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.patch.25503db8e845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r357095386
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
> @@ -0,0 +1,85 @@
> [...]
> +      requires = [ "spacecookie.socket" ];
> +
> +      serviceConfig = {
> +        Type = "notify";
> +        ExecStart = "${pkgs.haskellPackages.spacecookie}/bin/spacecookie ${configFile}";
> +        FileDescriptorStoreMax = 1;
> +        StandardError = "journal";
> +        NotifyAccess = "main";

From `systemd.service(5)`:
> If those options are used but NotifyAccess= is not configured, it will be implicitly set to main.
