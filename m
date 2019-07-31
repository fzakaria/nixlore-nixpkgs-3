From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passff-host: fix native messaging manifest path
Date: Wed, 31 Jul 2019 15:58:48 +0000
Message-ID: <65488.rc309302040@nixpkgs.nixlore.dev>
In-Reply-To: <65488.rc309197764@nixpkgs.nixlore.dev>
References: <65488@nixpkgs.nixlore.dev> <65488.rc309197764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65488#discussion_r309302040
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/passff-host/default.nix b/pkgs/tools/security/passff-host/default.nix
> @@ -1,27 +1,41 @@
> [...]
>    buildInputs = [ python3 ];
> +  makeFlags = [ "VERSION=${version}" ];
>  
>    patchPhase = ''
>      sed -i 's#COMMAND = "pass"#COMMAND = "${pass}/bin/pass"#' src/passff.py
>    '';
>  
> +  nativeMessagingPaths = [

[previous head](https://github.com/NixOS/nixpkgs/commit/c73ff37cd5601c144138e1de57be3575bac8bb8e) is something that I do frequently, lots of uses like that in nixpkgs. So I'd say that's ideal.
