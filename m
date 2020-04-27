From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Mon, 27 Apr 2020 02:40:01 +0000
Message-ID: <85930.rc415471256@nixpkgs.nixlore.dev>
In-Reply-To: <85930.patch.5db5f2fc4e5f@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.patch.5db5f2fc4e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r415471256
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/create_deps.sh b/pkgs/development/dotnet-modules/python-language-server/create_deps.sh
> @@ -0,0 +1,29 @@
> +
> +# To use this script, clone the repo and set this variable to the checkout path:
> +CHECKOUT_PATH=/home/tom/tools/microsoft-python-language-server/

Instead of hard-coding, maybe this should read the first argument (`$1`) and use that as the checkout path? Obviously would error if `$1` doesn't exist, is not a directory, or was not specified.
