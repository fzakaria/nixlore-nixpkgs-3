From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nixos integration test ports
Date: Mon, 11 Nov 2019 00:01:31 +0000
Message-ID: <72835.rc344524474@nixpkgs.nixlore.dev>
In-Reply-To: <72835.patch.45b339b73638@nixpkgs.nixlore.dev>
References: <72835@nixpkgs.nixlore.dev> <72835.patch.45b339b73638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72835#discussion_r344524474
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -344,6 +345,18 @@ def systemctl(self, q, user=None):
>              )
>          return self.execute("systemctl {}".format(q))
>  
> +    def require_unit_state(self, unit, require_state="active"):
> +        with self.nested(
> +            "checking if unit ‘{}’ has reached state '{}'".format(unit, require_state)
> +        ):
> +            info = self.get_unit_info(unit)

Should this be allowed to accept `user` also? (like wait_for_unit)
