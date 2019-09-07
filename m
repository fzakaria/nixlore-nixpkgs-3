From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 242 -> 243
Date: Sat, 07 Sep 2019 13:25:24 +0000
Message-ID: <68096.rc321968997@nixpkgs.nixlore.dev>
In-Reply-To: <68096.patch.9c06aae94ad4@nixpkgs.nixlore.dev>
References: <68096@nixpkgs.nixlore.dev> <68096.patch.9c06aae94ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68096#discussion_r321968997
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -108,6 +100,13 @@ stdenv.mkDerivation {
>      "-Dsulogin-path=${utillinux}/bin/sulogin"
>      "-Dmount-path=${utillinux}/bin/mount"
>      "-Dumount-path=${utillinux}/bin/umount"
> +    "-Dcreate-log-dirs=false"
> +    # Upstream usese cgroupsv2 by default. To support docker and other

```suggestion
    # Upstream uses cgroupsv2 by default. To support docker and other
```
