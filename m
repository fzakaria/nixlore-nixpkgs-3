From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 11 Dec 2016 01:45:37 +0000
Message-ID: <20905.rc91845979@nixpkgs.nixlore.dev>
In-Reply-To: <20905.patch.54c0bf6d7b7d@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.patch.54c0bf6d7b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r91845979
X-GitHub-Login: spinus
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

This can break if password contains ``/``, but I don't have better idea what to do with it now.
