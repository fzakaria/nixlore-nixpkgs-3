From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimageTools: clean appimage-exec.sh options
Date: Tue, 07 Apr 2020 14:06:49 +0000
Message-ID: <82266.rc404836644@nixpkgs.nixlore.dev>
In-Reply-To: <82266.patch.3f9131d86b96@nixpkgs.nixlore.dev>
References: <82266@nixpkgs.nixlore.dev> <82266.patch.3f9131d86b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82266#discussion_r404836644
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -4,11 +4,15 @@
>  , lib, runCommand }:
>  
>  rec {
> -  appimage-exec = pkgs.substituteAll {
> +  appimage-exec = with pkgs; substituteAll {

```suggestion
  appimage-exec = substituteAll {
```

It's best to be explicit about the dependencies and add it to the function parameters instead.
