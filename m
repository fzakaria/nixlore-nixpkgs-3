From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] journalwatch: fix broken package, general maintenance
Date: Sun, 14 Apr 2019 13:46:20 +0000
Message-ID: <59424.rc275157758@nixpkgs.nixlore.dev>
In-Reply-To: <59424.patch.e916cdf02de6@nixpkgs.nixlore.dev>
References: <59424@nixpkgs.nixlore.dev> <59424.patch.e916cdf02de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59424#discussion_r275157758
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/journalwatch.nix b/nixos/modules/services/logging/journalwatch.nix
> @@ -199,33 +221,34 @@ in {
> [...]
>        home = dataDir;
> -      # for journal access
> -      group = "systemd-journal";
> +      group = group;
>      };
>  
> +    systemd.tmpfiles.rules = [
> +      "d ${dataDir} 0750 ${user} ${group} - -"

Please replace with [StateDirectory and StateDirectoryMode](https://www.freedesktop.org/software/systemd/man/systemd.exec.html) as this is preferred over tmpfiles.d.
