From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Teleconsole
Date: Wed, 10 Oct 2018 02:53:27 +0000
Message-ID: <48108.rc223922865@nixpkgs.nixlore.dev>
In-Reply-To: <48108.patch.6327ba8fbd47@nixpkgs.nixlore.dev>
References: <48108@nixpkgs.nixlore.dev> <48108.patch.6327ba8fbd47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48108#discussion_r223922865
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/teleconsole/deps.nix b/pkgs/tools/misc/teleconsole/deps.nix
> @@ -0,0 +1,11 @@
> +[
> +    {
> +      goPackagePath = "github.com/gravitational/teleport";
> +      fetch = {
> +        type = "git";
> +        url = "https://github.com/gravitational/teleport";
> +        rev = "2cb40abd8ea8fb2915304ea4888b5b9f3e5bc223"; # v2.0.0-alpha.4

Can you add a comment that this is asked for here https://github.com/gravitational/teleconsole/blob/09591f227c2a8df4c68af8bc4adfadfc596f4ed2/Makefile#L8 ?

I assume this will be vendored eventually.
