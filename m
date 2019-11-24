From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add systemd analyze test
Date: Sun, 24 Nov 2019 19:37:56 +0000
Message-ID: <74066.rc349942249@nixpkgs.nixlore.dev>
In-Reply-To: <74066@nixpkgs.nixlore.dev>
References: <74066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74066#discussion_r349942249
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -525,6 +526,36 @@ def screenshot(self, filename: str) -> None:
> [...]
> +        # Copy the file to the shared directory inside VM
> +        if not self.is_up():
> +            raise Exception("The machine needs to be up for copying")
> +        self.succeed("mkdir -p {}".format(shlex.quote(shared_temp_in)))
> +        self.succeed("cp -r {} {}".format(shlex.quote(source), shlex.quote(src_in)))
> +        self.succeed("sync")
> +        # Copy the file from the shared directory outside VM
> +        ret = subprocess.run(["mkdir", "-p", tgt])

This probably can also be done with python stdlib instead of shelling out to `mkdir`.
