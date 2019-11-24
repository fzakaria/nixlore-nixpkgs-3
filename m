From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add systemd analyze test
Date: Sun, 24 Nov 2019 19:37:02 +0000
Message-ID: <74066.rc349942202@nixpkgs.nixlore.dev>
In-Reply-To: <74066@nixpkgs.nixlore.dev>
References: <74066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74066#discussion_r349942202
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -525,6 +526,36 @@ def screenshot(self, filename: str) -> None:
> [...]
> +        shared_temp = tempfile.mkdtemp(dir=self.shared_dir)
> +        shared_temp_basename = re.sub(r".*/", "", shared_temp)
> +        shared_temp_in = "{}/{}".format(int_shared_dir, shared_temp_basename)
> +        src_out = "{}/{}".format(shared_temp, filename)
> +        src_in = "{}/{}".format(shared_temp_in, filename)
> +        tgt = "{}/{}/".format(out_dir, target_dir)
> +        # Copy the file to the shared directory inside VM
> +        if not self.is_up():

current behaviour in the `Machine` class is to start machines if you request things from them, so we should do here, too.
