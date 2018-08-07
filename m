From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mycli: 1.6.0 -> 1.17.0
Date: Tue, 07 Aug 2018 06:55:42 +0000
Message-ID: <44571.rc208117414@nixpkgs.nixlore.dev>
In-Reply-To: <44571.rc208115816@nixpkgs.nixlore.dev>
References: <44571@nixpkgs.nixlore.dev> <44571.rc208115816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44571#discussion_r208117414
X-GitHub-Login: kalbasit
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

From nowhere, and so the library will end up calling [write_default_config](https://github.com/dbcli/mycli/blob/dde8320b04f42345a1b83520ac646b2bc06ea229/mycli/main.py#L134-L135) which writes the config file at `/homeless-shelter/.myclirc` and that of course fails. Setting the myclirc stops it from writing the config file. Also, I specified the `log_file` option because another test invokes logging and that defaults to `/homeless-shelter/.mycli.log`.
