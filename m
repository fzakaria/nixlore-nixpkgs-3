From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: fix export
Date: Tue, 13 Apr 2021 15:46:50 +0000
Message-ID: <80068.rc612568817@nixpkgs.nixlore.dev>
In-Reply-To: <80068.patch.1a0edf135a30@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev> <80068.patch.1a0edf135a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068#discussion_r612568817
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -256,9 +256,13 @@ rec {
>        '');
>      in
>      runCommand name {} ''
> -      mkdir -p $out
>        cd ${result}
> -      cp layer.tar json VERSION $out
> +      if [ -e json && -e VERSION ] ; then

This doesn't seem to work. I'm getting 
```
/build/.attr-0: line 2: [: missing `]'
```

Maybe using `[[` and `]]`is appropriate here?
