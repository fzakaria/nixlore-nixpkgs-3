From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-telegram-bot: 12.3.0 -> 12.7
Date: Sun, 03 May 2020 17:57:01 +0000
Message-ID: <86652.rc419137437@nixpkgs.nixlore.dev>
In-Reply-To: <86652.patch.0a4c59d35794@nixpkgs.nixlore.dev>
References: <86652@nixpkgs.nixlore.dev> <86652.patch.0a4c59d35794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86652#discussion_r419137437
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
> @@ -10,27 +11,17 @@
> [...]
>    checkInputs = [ pytest ];
> -  propagatedBuildInputs = [ certifi future urllib3 tornado ];
> +  propagatedBuildInputs = [ certifi future urllib3 tornado decorator ];
> +
> +  pipInstallFlags = "--install-option '--with-upstream-urllib3'";
>  
>    # tests not included with release
>    doCheck = false;

just to ensure that it's not trivially broken
```suggestion
  doCheck = false;
  pythonImportsCheck = [ "telegram" ];
```
