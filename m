From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwsyncandshare: init at 11.6.703
Date: Wed, 23 May 2018 08:20:30 +0000
Message-ID: <39085.rc190160147@nixpkgs.nixlore.dev>
In-Reply-To: <39085.rc190087170@nixpkgs.nixlore.dev>
References: <39085@nixpkgs.nixlore.dev> <39085.rc190087170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39085#discussion_r190160147
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bwsyncandshare/default.nix b/pkgs/applications/networking/bwsyncandshare/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "bwSyncAndShare-${version}";
> +  version = "11.6.703";
> +
> +  src = fetchurl {
> +    # No version-numbered tarball available, only a "Latest" version.
> +    # This will break whenever a new version is published.
> +    url = https://download.bwsyncandshare.kit.edu/clients/bwSyncAndShare_Latest_Linux.tar.gz;

@yegortimoshenko thank you. Unfortunately the LICENSE file included with the tarball clearly prohibits redistribution.  I will ask them to provide stable download links. Closing this until they do.
