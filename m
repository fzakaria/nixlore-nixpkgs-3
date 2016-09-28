From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Wed, 28 Sep 2016 06:40:12 +0000
Message-ID: <19023.rc80851223@nixpkgs.nixlore.dev>
In-Reply-To: <19023.patch.5bc7ae7adb66@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev> <19023.patch.5bc7ae7adb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#discussion_r80851223
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
> @@ -1,55 +1,67 @@
> [...]
>    preFixup = ''
> -    wrapProgram "$out/bin/kube-proxy" --prefix PATH : "${iptables}/bin"
> -    wrapProgram "$out/bin/kubelet" --prefix PATH : "${stdenv.lib.makeBinPath [ utillinux procps-ng ]}"
> -    chmod +x "$out/libexec/kubernetes/safe_format_and_mount"
> -    wrapProgram "$out/libexec/kubernetes/safe_format_and_mount" --prefix PATH : "${stdenv.lib.makeBinPath [ e2fsprogs utillinux ]}"
> -    substituteInPlace "$out"/libexec/kubernetes/cluster/update-storage-objects.sh \
> -      --replace KUBE_OUTPUT_HOSTBIN KUBE_BIN
> +    wrapProgram "$out/bin/hyperkube" --prefix PATH : "${iptables}/bin:${coreutils}/bin"

stdenv.lib.makeBinPath
