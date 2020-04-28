From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.fingers: init at 1.0.1
Date: Tue, 28 Apr 2020 21:54:25 +0000
Message-ID: <85529.rc416947199@nixpkgs.nixlore.dev>
In-Reply-To: <85529.patch.d95ac63fd77e@nixpkgs.nixlore.dev>
References: <85529@nixpkgs.nixlore.dev> <85529.patch.d95ac63fd77e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85529#discussion_r416947199
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -109,6 +109,19 @@ in rec {
> [...]
>  
> +  fingers = mkDerivation {
> +    pluginName = "fingers";
> +    version = "1.0.1";
> +    src = fetchFromGitHub {
> +      owner = "Morantron";
> +      repo = "tmux-fingers";
> +      rev = "d722ec7b3af18924f902a77c9e0beda5ca643f04";

```suggestion
      rev = version;
```
This will check out the tag corresponding to v1.0.1
