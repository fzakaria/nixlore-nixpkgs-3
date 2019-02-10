From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_12: init at 1.12beta2
Date: Sun, 10 Feb 2019 10:31:09 +0000
Message-ID: <54950.rc255331802@nixpkgs.nixlore.dev>
In-Reply-To: <54950.patch.ce7e6e16b085@nixpkgs.nixlore.dev>
References: <54950@nixpkgs.nixlore.dev> <54950.patch.ce7e6e16b085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54950#discussion_r255331802
X-GitHub-Login: Mic92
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

I think we need some more of these on macOS:

```
##### os/user with tag osusergo
--- FAIL: TestCurrent (0.01s)
    user_test.go:22: Current: user: Current not implemented on darwin/amd64 (got (*user.User)(nil))
--- FAIL: TestLookup (0.00s)
    user_test.go:65: Current: user: Current not implemented on darwin/amd64
--- FAIL: TestLookupId (0.00s)
    user_test.go:86: Current: user: Current not implemented on darwin/amd64
FAIL
FAIL    os/user 0.050s
2019/02/10 10:06:56 Failed: exit status 1
```
