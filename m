From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add test driver py copy from vm
Date: Sun, 24 Nov 2019 20:36:18 +0000
Message-ID: <74077.rc349945475@nixpkgs.nixlore.dev>
In-Reply-To: <74077.patch.ad38a08ecbf1@nixpkgs.nixlore.dev>
References: <74077@nixpkgs.nixlore.dev> <74077.patch.ad38a08ecbf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74077#discussion_r349945475
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -525,6 +527,35 @@ def screenshot(self, filename: str) -> None:
> [...]
> +        src_orig = pathlib.Path(source)
> +        int_shared_dir = pathlib.Path("/tmp/xchg")
> +        with tempfile.TemporaryDirectory(dir=self.shared_dir) as shared_td:
> +            shared_temp = pathlib.Path(shared_td)
> +            shared_temp_in = int_shared_dir / shared_temp.name
> +            src_in = shared_temp_in / src_orig.name
> +            src_out = shared_temp / src_orig.name
> +            tgt = out_dir / target_dir

this is the absolute path of target_dir. I'd suggest to inline that or at least move if immediately before the actual copy action.
