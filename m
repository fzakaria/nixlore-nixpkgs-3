From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: init at 4.2.10.23938
Date: Sat, 10 Aug 2019 00:04:53 +0000
Message-ID: <62708.rc312679743@nixpkgs.nixlore.dev>
In-Reply-To: <62708.rc309044042@nixpkgs.nixlore.dev>
References: <62708@nixpkgs.nixlore.dev> <62708.rc309044042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62708#discussion_r312679743
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    cp -R usr/bin $out/
> +
> +    # Remove library that refuses to be autoPatchelf'ed
> +    rm $out/lib/beyondcompare/ext/bcompare_ext_kde.amd64.so
> +
> +    substituteInPlace $out/bin/bcompare \
> +      --replace "/usr/lib/beyondcompare" "$out/lib/beyondcompare" \
> +      --replace "/bin/bash" "/usr/bin/env bash"

I would like to have `bash` there. Will `runtimeShell` be always `bash`? Couldn't find the info in docs.
