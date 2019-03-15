From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modemmanager: 1.7.990 -> 1.10.0
Date: Fri, 15 Mar 2019 12:27:40 +0000
Message-ID: <57689.rc265960171@nixpkgs.nixlore.dev>
In-Reply-To: <57689.patch.fd5c74c25c7c@nixpkgs.nixlore.dev>
References: <57689@nixpkgs.nixlore.dev> <57689.patch.fd5c74c25c7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57689#discussion_r265960171
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqmi/default.nix b/pkgs/development/libraries/libqmi/default.nix
> @@ -1,23 +1,36 @@
> [...]
> +    sha256 = "09w20dsgr16bgbqw5ds7r6j2s6ihwyalh9zpbjhcn7cvm0afbwgi";
>    };
>  
>    outputs = [ "out" "dev" "devdoc" ];
>  
> -  preBuild = ''
> +  preConfigure = ''
>      patchShebangs .

This should be more specific to avoid overpatching (not sure if this is actually a problem) and make reasoning about this cleaner. Also, this is usually done in `postPatch`.
