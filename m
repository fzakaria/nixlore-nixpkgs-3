From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Mon, 27 Aug 2018 20:29:46 +0000
Message-ID: <45638.rc213104742@nixpkgs.nixlore.dev>
In-Reply-To: <45638.patch.64fd3f10aaac@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.patch.64fd3f10aaac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213104742
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/incron/default_path.patch b/pkgs/tools/system/incron/default_path.patch
> @@ -0,0 +1,36 @@
> [...]
> + 
> + PROC_MAP UserTable::s_procMap;
> + 
> +@@ -597,12 +594,20 @@ void UserTable::RunAsUser(std::string cmd) const
> +     if (clearenv() != 0)
> +       goto failed;
> + 
> ++    // try to recreate the user path as best as possible

The profiles are arbitrary. `NIX_PROFILES` environment variable would contain all of them but that probably will not be available to the systemd service. Instead, it is common to provide `extraPackages` option in the NixOS module and then add them to the service ([example](https://github.com/NixOS/nixpkgs/blob/9b2f1145e7fecea81e7be7a0a2dbaee20effc8bc/nixos/modules/services/networking/firewall.nix#L554)).
