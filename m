From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-oss: init at 1.44.2
Date: Tue, 28 Apr 2020 01:40:21 +0000
Message-ID: <86122.rc416264951@nixpkgs.nixlore.dev>
In-Reply-To: <86122.rc415974000@nixpkgs.nixlore.dev>
References: <86122@nixpkgs.nixlore.dev> <86122.rc415974000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86122#discussion_r416264951
X-GitHub-Login: offlinehacker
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

I don't know if that's good. What if I want to use electron_8 instead of 7 and override derivation. It becomes a bit wierd overriding electron_7 with electron_8. The same happens if I am overriding src with never vscode that requires electron_8.
