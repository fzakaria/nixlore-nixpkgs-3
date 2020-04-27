From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-oss: init at 1.44.2
Date: Mon, 27 Apr 2020 19:09:33 +0000
Message-ID: <86122.rc416077219@nixpkgs.nixlore.dev>
In-Reply-To: <86122.rc415974000@nixpkgs.nixlore.dev>
References: <86122@nixpkgs.nixlore.dev> <86122.rc415974000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86122#discussion_r416077219
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22480,6 +22480,10 @@ in
>  
>    vscodium = callPackage ../applications/editors/vscode/vscodium.nix { };
>  
> +  vscode-oss = callPackage ../applications/editors/vscode-oss {
> +    electron = electron_7;

I am going through the whole nixpkgs tree and it seems it's more common just require the electron_7 directly in your vscode-oss package. I will send the PR to remove this usage in the outstanding 2-3 or packages which do it this way and add unnecessary extra lines to all-packages.nix.
