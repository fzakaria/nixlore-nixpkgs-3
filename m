From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add test driver py copy from vm
Date: Sun, 24 Nov 2019 20:30:36 +0000
Message-ID: <74077.rc349945114@nixpkgs.nixlore.dev>
In-Reply-To: <74077.patch.ad38a08ecbf1@nixpkgs.nixlore.dev>
References: <74077@nixpkgs.nixlore.dev> <74077.patch.ad38a08ecbf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74077#discussion_r349945114
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -525,6 +527,35 @@ def screenshot(self, filename: str) -> None:
>              if ret.returncode != 0:
>                  raise Exception("Cannot convert screenshot")
>  
> +    def copy_from_vm(self, source: str, target_dir: str = "") -> None:
> +        """Copy a file from the VM (specified by an in-VM source path) to $out
> +        (with an optional subdirectory parameter). The file is copied via the
> +        shared directory.

What about

> to a path relative to `$out`

> via the `shared_dir` shared amongst all VMs.
