From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nixos integration test ports
Date: Tue, 05 Nov 2019 19:04:24 +0000
Message-ID: <72835.rc342742556@nixpkgs.nixlore.dev>
In-Reply-To: <72835.patch.45b339b73638@nixpkgs.nixlore.dev>
References: <72835@nixpkgs.nixlore.dev> <72835.patch.45b339b73638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72835#discussion_r342742556
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -655,6 +655,27 @@ def wait_for_x(self):
>                  if status == 0:
>                      return
>  
> +    def get_window_names(self):
> +        return self.succeed(
> +            r"xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'"

can we not use `xwininfo`? I'm sure there's a python library just for this.
