From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passff-host: fix native messaging manifest path
Date: Wed, 31 Jul 2019 16:09:05 +0000
Message-ID: <65488.rc309307240@nixpkgs.nixlore.dev>
In-Reply-To: <65488.rc309197764@nixpkgs.nixlore.dev>
References: <65488@nixpkgs.nixlore.dev> <65488.rc309197764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65488#discussion_r309307240
X-GitHub-Login: arcnmx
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

Sure, pushed.
