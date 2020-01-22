From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: ebf2eaf515e46abd43bc798e7e4ba77bfe529218 --> 1.20.1
Date: Wed, 22 Jan 2020 08:12:41 +0000
Message-ID: <78150.rc369416798@nixpkgs.nixlore.dev>
In-Reply-To: <78150.patch.c4df7fa28858@nixpkgs.nixlore.dev>
References: <78150@nixpkgs.nixlore.dev> <78150.patch.c4df7fa28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78150#discussion_r369416798
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ipxe/default.nix b/pkgs/tools/misc/ipxe/default.nix
> @@ -20,14 +18,16 @@ let
>  in
>  
>  stdenv.mkDerivation {

Also needs `rec` so that `version` can be used in `fetchFromGitHub`

```suggestion
stdenv.mkDerivation rec {
```
