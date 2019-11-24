From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add systemd analyze test
Date: Sun, 24 Nov 2019 19:35:23 +0000
Message-ID: <74066.rc349942124@nixpkgs.nixlore.dev>
In-Reply-To: <74066@nixpkgs.nixlore.dev>
References: <74066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74066#discussion_r349942124
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -525,6 +526,36 @@ def screenshot(self, filename: str) -> None:
> [...]
> +    def copy_from_vm(self, source: str, target_dir: str = "") -> None:
> +        """Copy a file from the VM (specified by an in-VM source path) to $out
> +        (with an optional subdirectory parameter). The file is copied via the
> +        shared directory.
> +        """
> +        # Compute the source, target, and intermediate shared file names
> +        out_dir = os.environ.get("out", os.getcwd())
> +        filename = re.sub(r".*/", "", source)

Please use `pathlib` here to calculate basenames and assemble paths:

https://docs.python.org/3/library/pathlib.html#methods-and-properties
