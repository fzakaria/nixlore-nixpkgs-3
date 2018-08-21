From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux-libre: init
Date: Tue, 21 Aug 2018 09:58:38 +0000
Message-ID: <45411.rc211547728@nixpkgs.nixlore.dev>
In-Reply-To: <45411.patch.be356b3d4a2b@nixpkgs.nixlore.dev>
References: <45411@nixpkgs.nixlore.dev> <45411.patch.be356b3d4a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45411#discussion_r211547728
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-libre.nix b/pkgs/os-specific/linux/kernel/linux-libre.nix
> @@ -0,0 +1,34 @@
> [...]
> +let
> +  majorMinor = lib.versions.majorMinor linux.modDirVersion;
> +
> +  major = lib.versions.major linux.modDirVersion;
> +  minor = lib.versions.minor linux.modDirVersion;
> +  patch = lib.versions.patch linux.modDirVersion;
> +
> +in linux.override {

For things like kernels, I would like to see a maintainer.
