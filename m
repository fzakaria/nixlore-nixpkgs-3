From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: init at 5.3.3
Date: Fri, 25 Sep 2020 21:42:00 +0000
Message-ID: <75772.rc495254532@nixpkgs.nixlore.dev>
In-Reply-To: <75772.patch.31ae9dd6abb9@nixpkgs.nixlore.dev>
References: <75772@nixpkgs.nixlore.dev> <75772.patch.31ae9dd6abb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75772#discussion_r495254532
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  passthru.updateScript = genericUpdater {
> +    inherit pname version;
> +    versionLister = writeShellScript "nncp-versionLister" ''
> +      echo "# Versions for $1:" >> "$2"
> +      ${curl}/bin/curl -s http://www.nncpgo.org/Tarballs.html | ${perl}/bin/perl -lne 'print $1 if /Release.*>([0-9.]+)</'
> +      '';

```suggestion
    '';
```
