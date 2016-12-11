From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 11 Dec 2016 07:37:24 +0000
Message-ID: <20905.rc91850017@nixpkgs.nixlore.dev>
In-Reply-To: <20905.rc91845979@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.rc91845979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r91850017
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/openstack/common.nix b/nixos/modules/virtualisation/openstack/common.nix
> @@ -0,0 +1,49 @@
> [...]
> +    then ''$(cat ${secretOption.value})''
> +    else ''${secretOption.value}'';
> +
> +
> +  # A shell script string help to replace at runtime in a file the
> +  # pattern of a secret by its value.
> +  replaceSecret = secretOption: filename: ''
> +    sed -i "s/${secretOption.pattern}/${getSecret secretOption}/g" ${filename}

;)
In fact, I would like to have an "easy to use" mode. If someone wants to test the module, or deploy a dev environment, he doesn't have to handle password file and manually manage its password.
