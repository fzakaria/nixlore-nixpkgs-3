From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: Add sed dependency.
Date: Tue, 25 Dec 2018 17:58:17 +0000
Message-ID: <52846.rc243920615@nixpkgs.nixlore.dev>
In-Reply-To: <52846.patch.224cd007c1c8@nixpkgs.nixlore.dev>
References: <52846@nixpkgs.nixlore.dev> <52846.patch.224cd007c1c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52846#discussion_r243920615
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/fakeroot/default.nix b/pkgs/tools/system/fakeroot/default.nix
> @@ -39,6 +39,9 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> +  postInstall = ''
> +    sed -i -e "s#for dir in \`echo \$PATHS | sed 's/:/ /g'\`#for dir in \`echo \$PATHS | ${gnused}/bin/sed 's/:/ /g'\`#" $out/bin/fakeroot

You could use a shorter.
```
sed -i -e "s#\<sed\>#${gnused}/bin/sed#g" $out/bin/fakeroot
```
Or you could even move it to `postUnpack`:
```
sed -i "s@sed@$(type -p sed)@g" ${name}/scripts/fakeroot.in
```
