From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-server: build against jre_headless
Date: Thu, 02 Apr 2020 06:40:02 +0000
Message-ID: <84075.rc402083082@nixpkgs.nixlore.dev>
In-Reply-To: <84075.patch.9b540ccd6dc4@nixpkgs.nixlore.dev>
References: <84075@nixpkgs.nixlore.dev> <84075.patch.9b540ccd6dc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84075#discussion_r402083082
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft-server/default.nix b/pkgs/games/minecraft-server/default.nix
> @@ -26,9 +27,13 @@ stdenv.mkDerivation {
>  
>    meta = {

since we are doing some linting
```suggestion
  meta = with stdenv.lib; {
```
