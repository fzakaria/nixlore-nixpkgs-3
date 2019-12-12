From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Thu, 12 Dec 2019 11:32:53 +0000
Message-ID: <75103.rc357096267@nixpkgs.nixlore.dev>
In-Reply-To: <75103.patch.25503db8e845@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.patch.25503db8e845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r357096267
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
> @@ -0,0 +1,85 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      requires = [ "spacecookie.socket" ];
> +
> +      serviceConfig = {
> +        Type = "notify";
> +        ExecStart = "${pkgs.haskellPackages.spacecookie}/bin/spacecookie ${configFile}";
> +        FileDescriptorStoreMax = 1;
> +        StandardError = "journal";

From `systemd.exec(5)`:
> This setting defaults to the value set with DefaultStandardError= in systemd-system.conf(5), which defaults to inherit.

This means that the same output as stdout is used which in turn is:
> This setting defaults to the value set with DefaultStandardOutput= in systemd-system.conf(5), which defaults to journal.
