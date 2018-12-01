From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whipper: 0.7.0 -> 0.7.2
Date: Sat, 01 Dec 2018 01:08:51 +0000
Message-ID: <51302.rc238044308@nixpkgs.nixlore.dev>
In-Reply-To: <51302.patch.cb452d02c2ad@nixpkgs.nixlore.dev>
References: <51302@nixpkgs.nixlore.dev> <51302.patch.cb452d02c2ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51302#discussion_r238044308
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/whipper/default.nix b/pkgs/applications/audio/whipper/default.nix
> @@ -3,13 +3,13 @@
>  
>  python2.pkgs.buildPythonApplication rec {
>    name = "whipper-${version}";
> -  version = "0.7.0";
> +  version = "0.7.2";

The following should make the patch unnecessary:

```
makeWrapperArgs = [
  "--prefix" "PATH" ":" "${stdenv.lib.makeBinPath [ utillinux ]}"
];
```
