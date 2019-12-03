From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Tue, 03 Dec 2019 23:38:23 +0000
Message-ID: <73237.rc353480562@nixpkgs.nixlore.dev>
In-Reply-To: <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r353480562
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -710,6 +711,13 @@ def unblock(self):
>          """
>          self.send_monitor_command("set_link virtio-net-pci.1 on")
>  
> +    def copy_file_from_host(self, from_path, to_path):

This probably needs type annotations and a rebase, as the test driver got annotations too.
