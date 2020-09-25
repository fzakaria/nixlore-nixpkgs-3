From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: init at 5.3.3
Date: Fri, 25 Sep 2020 21:41:44 +0000
Message-ID: <75772.rc495254344@nixpkgs.nixlore.dev>
In-Reply-To: <75772.patch.31ae9dd6abb9@nixpkgs.nixlore.dev>
References: <75772@nixpkgs.nixlore.dev> <75772.patch.31ae9dd6abb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75772#discussion_r495254344
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    sha256 = "1l35ndzrvpfim29jn1p0bwmc8w892z44nsrdnay28k229r9dhz3h";
> +  };
> +
> +  passthru.updateScript = genericUpdater {
> +    inherit pname version;
> +    versionLister = writeShellScript "nncp-versionLister" ''
> +      echo "# Versions for $1:" >> "$2"
> +      ${curl}/bin/curl -s http://www.nncpgo.org/Tarballs.html | ${perl}/bin/perl -lne 'print $1 if /Release.*>([0-9.]+)</'

You may find this more elegant:

```
${curl}/bin/curl -s http://www.nncpgo.org/Tarballs.html | ${pup}/bin/pup 'body > table:nth-child(9) > tbody:nth-child(2) > tr:nth-child(1) > td:nth-child(1) > a:nth-child(1) text{}'
```
