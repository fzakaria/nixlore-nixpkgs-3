From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forked-daapd: init at 27.2
Date: Sat, 10 Oct 2020 13:44:32 +0000
Message-ID: <85550.rc502792243@nixpkgs.nixlore.dev>
In-Reply-To: <85550.rc502773255@nixpkgs.nixlore.dev>
References: <85550@nixpkgs.nixlore.dev> <85550.rc502773255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85550#discussion_r502792243
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/forked-daapd/default.nix b/pkgs/servers/forked-daapd/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +let
> +  version = "27.2";
> +  name = "forked-daapd";
> +in stdenv.mkDerivation {
> +  inherit name;
> +
> +  src = fetchFromGitHub {
> +    repo = name;

I may be holding this wrong but these suggestions give me:

```
error: undefined variable 'pname' at /home/flo/nixpkgs/pkgs/servers/forked-daapd/default.nix:39:12
```
