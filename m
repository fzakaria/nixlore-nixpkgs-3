From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mycli: 1.6.0 -> 1.17.0
Date: Tue, 07 Aug 2018 06:48:22 +0000
Message-ID: <44571.rc208115816@nixpkgs.nixlore.dev>
In-Reply-To: <44571.patch.e9cb147a3791@nixpkgs.nixlore.dev>
References: <44571@nixpkgs.nixlore.dev> <44571.patch.e9cb147a3791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44571#discussion_r208115816
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/mycli/default.nix b/pkgs/tools/admin/mycli/default.nix
> @@ -1,28 +1,31 @@
> [...]
> +
> +  checkInputs = with pythonPackages; [ pytest mock ];
>  
> -  # No tests in archive. Newer versions do include tests
> -  doCheck = false;
> +  preCheck = ''
> +    echo '[main]' > /tmp/myclirc
> +    echo 'log_file = /tmp/mycli.test.log' >> /tmp/myclirc

From where would `myclirc` be read without the patch?
