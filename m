From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add systemd analyze test
Date: Sun, 24 Nov 2019 19:36:12 +0000
Message-ID: <74066.rc349942159@nixpkgs.nixlore.dev>
In-Reply-To: <74066@nixpkgs.nixlore.dev>
References: <74066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74066#discussion_r349942159
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -525,6 +526,36 @@ def screenshot(self, filename: str) -> None:
> [...]
> +        (with an optional subdirectory parameter). The file is copied via the
> +        shared directory.
> +        """
> +        # Compute the source, target, and intermediate shared file names
> +        out_dir = os.environ.get("out", os.getcwd())
> +        filename = re.sub(r".*/", "", source)
> +        int_shared_dir = "/tmp/xchg"
> +        shared_temp = tempfile.mkdtemp(dir=self.shared_dir)

This should use [`tempfile.TemporaryDirectory`](https://devdocs.io/python~3.7/library/tempfile#tempfile.TemporaryDirectory) as a context manager, it also takes care of cleaning up afterwards.
