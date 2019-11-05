From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nixos integration test ports
Date: Tue, 05 Nov 2019 16:05:23 +0000
Message-ID: <72835.rc342647791@nixpkgs.nixlore.dev>
In-Reply-To: <72835.patch.45b339b73638@nixpkgs.nixlore.dev>
References: <72835@nixpkgs.nixlore.dev> <72835.patch.45b339b73638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72835#discussion_r342647791
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -344,6 +345,18 @@ def systemctl(self, q, user=None):
>              )
>          return self.execute("systemctl {}".format(q))
>  
> +    def require_active_unit(self, unit):

We could probably rename this to `require_unit_state`, with an optional parameter defaulting to `active`.
