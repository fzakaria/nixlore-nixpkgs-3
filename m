From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-oss: init at 1.44.2
Date: Mon, 27 Apr 2020 17:34:59 +0000
Message-ID: <86122.rc416012003@nixpkgs.nixlore.dev>
In-Reply-To: <86122.rc415977011@nixpkgs.nixlore.dev>
References: <86122@nixpkgs.nixlore.dev> <86122.rc415977011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86122#discussion_r416012003
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode-oss/default.nix b/pkgs/applications/editors/vscode-oss/default.nix
> @@ -0,0 +1,214 @@
> [...]
> +    mimeType = "x-scheme-handler/vscode;";
> +    extraEntries = ''
> +      NoDisplay=true
> +      Keywords=vscode;
> +    '';
> +  };
> +
> +  electronWrapper = writeScript "electron" ''

I need additional `if` condition, and this cannot be done by `makeWrapper` as far as I know.
