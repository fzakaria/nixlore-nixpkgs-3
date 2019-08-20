From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Tue, 20 Aug 2019 23:15:44 +0000
Message-ID: <66496.rc315942159@nixpkgs.nixlore.dev>
In-Reply-To: <66496.rc315874329@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev> <66496.rc315874329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#discussion_r315942159
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
> @@ -55,12 +59,14 @@ let
>        cp build/pause/pause "$pause/bin/pause"
>        cp -R docs/man/man1 "$man/share/man"
> 
> +      ${optionalString ((builtins.compareVersions version "1.15") < 0) ''

ok, didn't knew that
