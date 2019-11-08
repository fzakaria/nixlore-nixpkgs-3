From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: improve get_unit_info expressiveness on failure
Date: Fri, 08 Nov 2019 10:10:45 +0000
Message-ID: <73032.rc344102726@nixpkgs.nixlore.dev>
In-Reply-To: <73032.patch.5854aaf680e3@nixpkgs.nixlore.dev>
References: <73032@nixpkgs.nixlore.dev> <73032.patch.5854aaf680e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73032#discussion_r344102726
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -319,7 +319,11 @@ def wait_for_unit(self, unit, user=None):
>      def get_unit_info(self, unit, user=None):
>          status, lines = self.systemctl('--no-pager show "{}"'.format(unit), user)
>          if status != 0:
> -            return None
> +            raise Exception(
> +                'retrieving the info for unit "{}" {} failed with exit code {}'.format(

maybe write "retrieving systemctl info for unit ..." would be more expressive for users who see this for the first time without consulting the source code of the driver.
