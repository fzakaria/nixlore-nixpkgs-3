From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Mon, 11 Nov 2019 18:27:19 +0000
Message-ID: <73237.rc344846850@nixpkgs.nixlore.dev>
In-Reply-To: <73237.rc344843563@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.rc344843563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r344846850
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -710,6 +710,13 @@ def unblock(self):
>          """
>          self.send_monitor_command("set_link virtio-net-pci.1 on")
>  
> +    def copy_file_from_host(self, from_path, to_path):
> +        """Copy a file to the machine.
> +        """
> +        with open(from_path, "r") as f:

yeah i thought so to. but would that work with `echo` ?
