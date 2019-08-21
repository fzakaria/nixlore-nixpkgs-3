From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen: 4.8.3 -> 4.8.5, unbreak
Date: Wed, 21 Aug 2019 19:22:53 +0000
Message-ID: <67119.rc316361008@nixpkgs.nixlore.dev>
In-Reply-To: <67119.patch.8fe244edce02@nixpkgs.nixlore.dev>
References: <67119@nixpkgs.nixlore.dev> <67119.patch.8fe244edce02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67119#discussion_r316361008
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.8.nix b/pkgs/applications/virtualization/xen/4.8.nix
> @@ -43,18 +43,23 @@ let
>      sha256 = "0gaz93kb33qc0jx6iphvny0yrd17i8zhcl3a9ky5ylc2idz0wiwa";
>    };
>  
> +  # Ported from
> +  #"https://xenbits.xen.org/gitweb/?p=qemu-xen.git;a=patch;h=e014dbe74e0484188164c61ff6843f8a04a8cb9d";
> +  #"https://xenbits.xen.org/gitweb/?p=qemu-xen.git;a=patch;h=0e3b891fefacc0e49f3c8ffa3a753b69eb7214d2";
> +  qemuGlusterfs6Fix = ./qemu-gluster-6-compat.diff;

nixpkgs policy generally is to not include petches if we can fetchpatch them. Can you change this?
