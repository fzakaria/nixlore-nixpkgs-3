From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Tue, 26 Feb 2019 12:57:49 +0000
Message-ID: <56411.rc260272212@nixpkgs.nixlore.dev>
In-Reply-To: <56411.r207934938@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.r207934938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r260272212
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/oci-wrapper/default.nix b/pkgs/build-support/oci-wrapper/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  sysMounts = [
> +      { destination = "/proc"; type = "proc"; source = "proc"; }
> +      { destination = "/dev"; type = "tmpfs"; source = "tmpfs"; options = [ "nosuid" "strictatime" "mode=755" "size=65536k" ]; }
> +      { destination = "/dev/pts"; type = "devpts"; source = "devpts"; options = [ "nosuid" "noexec" "newinstance" "ptmxmode=0666" "mode=755" "gid=5" ]; }
> +      { destination = "/dev/shm"; type = "tmpfs"; source = "shm"; options = [ "nosuid" "noexec" "nodev" "mode=1777" "size=65536k" ]; }
> +      { destination = "/dev/mqueue"; type = "mqueue"; source = "mqueue"; options = [ "nosuid" "noexec" "nodev" ]; }
> +      { destination = "/sys"; type = "sysfs"; source = "sysfs"; options = [ "nosuid" "noexec" "nodev" "ro" ]; }
> +      { destination = "/sys/fs/cgroup"; type = "cgroup"; source = "cgroup"; options = [ "nosuid" "noexec" "nodev" "realatime" "ro" ]; }

These are quite long. Could we split them onto multiple lines?
