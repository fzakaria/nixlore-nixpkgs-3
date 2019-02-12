From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_12: init at 1.12beta2
Date: Tue, 12 Feb 2019 11:27:29 +0000
Message-ID: <54950.rc255911690@nixpkgs.nixlore.dev>
In-Reply-To: <54950.rc255331802@nixpkgs.nixlore.dev>
References: <54950@nixpkgs.nixlore.dev> <54950.rc255331802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54950#discussion_r255911690
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.12.nix b/pkgs/development/compilers/go/1.12.nix
> @@ -0,0 +1,238 @@
> [...]
> +    echo '#!${stdenv.shell}' > misc/cgo/testplugin/test.bash
> +  '' + optionalString stdenv.isDarwin ''
> +    substituteInPlace src/race.bash --replace \
> +      "sysctl machdep.cpu.extfeatures | grep -qv EM64T" true
> +    sed -i 's,strings.Contains(.*sysctl.*,true {,' src/cmd/dist/util.go
> +    sed -i 's,"/etc","'"$TMPDIR"'",' src/os/os_test.go
> +    sed -i 's,/_go_os_test,'"$TMPDIR"'/_go_os_test,' src/os/path_test.go
> +

It's not so much "not implemented" as "we ran the implementation, and it bailed because we're missing some files/env vars it expected to find". Just disabling the tests will do, but I might be able to do a prettier fix.
