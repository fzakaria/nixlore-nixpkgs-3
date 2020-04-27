From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-oss: init at 1.44.2
Date: Mon, 27 Apr 2020 16:47:01 +0000
Message-ID: <86122.rc415977011@nixpkgs.nixlore.dev>
In-Reply-To: <86122.r401130076@nixpkgs.nixlore.dev>
References: <86122@nixpkgs.nixlore.dev> <86122.r401130076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86122#discussion_r415977011
X-GitHub-Login: prusnak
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

Shouldn't this be just `makeWrapper` call in the `postFixup`?

Similar to https://github.com/NixOS/nixpkgs/blob/5f814bf9cc466be415d784a9cbf0fbae65428c24/pkgs/applications/networking/instant-messengers/jitsi-meet-electron/default.nix#L44-L48
