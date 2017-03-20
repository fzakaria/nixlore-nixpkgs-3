From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update src
Date: Mon, 20 Mar 2017 04:32:13 +0000
Message-ID: <24107.rc106833998@nixpkgs.nixlore.dev>
In-Reply-To: <24107.patch.6e587c29dc78@nixpkgs.nixlore.dev>
References: <24107@nixpkgs.nixlore.dev> <24107.patch.6e587c29dc78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24107#discussion_r106833998
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/src/default.nix b/pkgs/applications/version-management/src/default.nix
> @@ -1,25 +1,32 @@
> [...]
>      patchShebangs .
>    '';
>  
>    makeFlags = [ "prefix=$(out)" ];
>  
> -  meta = {
> +  postInstall = ''
> +  wrapProgram $out/bin/src \

By convention I usually see the contents of multiline strings indented another two spaces.
