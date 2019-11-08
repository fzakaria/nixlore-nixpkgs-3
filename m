From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: improve get_unit_info expressiveness on failure
Date: Fri, 08 Nov 2019 10:24:50 +0000
Message-ID: <73032.rc344108206@nixpkgs.nixlore.dev>
In-Reply-To: <73032.patch.5854aaf680e3@nixpkgs.nixlore.dev>
References: <73032@nixpkgs.nixlore.dev> <73032.patch.5854aaf680e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73032#discussion_r344108206
X-GitHub-Login: Mic92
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

I agree with this. The current usage of this function in the code of this is buggy in the presents of returning `None`.
