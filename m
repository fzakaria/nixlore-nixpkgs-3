From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passff-host: fix native messaging manifest path
Date: Wed, 31 Jul 2019 14:25:36 +0000
Message-ID: <65488.rc309250311@nixpkgs.nixlore.dev>
In-Reply-To: <65488.rc309197764@nixpkgs.nixlore.dev>
References: <65488@nixpkgs.nixlore.dev> <65488.rc309197764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65488#discussion_r309250311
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

Sure, I'm never sure which seems like better convention and mostly just try to go for whatever seems least invasive. As a variable or inline with the for?

EDIT: eh pushed variable but it seems excessive style compared to just inlining it or even just `${thing[*]}` to make it less noisy, idunno, feel free to point out the style you want.

EDIT2: the variable approach seems overkill and silly so just going to inline instead and hope that's okay. See the [previous head](https://github.com/NixOS/nixpkgs/commit/c73ff37cd5601c144138e1de57be3575bac8bb8e) if you'd rather I go back to that.
