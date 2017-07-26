From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailutils: 2.2 -> 3.2
Date: Wed, 26 Jul 2017 21:24:34 +0000
Message-ID: <27595.rc129700391@nixpkgs.nixlore.dev>
In-Reply-To: <27595.patch.a810546c50cf@nixpkgs.nixlore.dev>
References: <27595@nixpkgs.nixlore.dev> <27595.patch.a810546c50cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27595#discussion_r129700391
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mailutils/default.nix b/pkgs/tools/networking/mailutils/default.nix
> @@ -1,36 +1,81 @@
> [...]
> +  preCheck = ''
> +    # Add missing files.
> +    cp ${builtins.toString readmsg-tests} readmsg/tests/
> +    for f in hdr.at nohdr.at twomsg.at weed.at; do
> +      mv readmsg/tests/*-$f readmsg/tests/$f
> +    done
> +    # Disable comsat tests that fail without tty in the sandbox.
> +    tty -s || echo > comsat/tests/testsuite.at

Would it be possible to use `script` here so we can run the tests?

There are several tasks for which I use something like the following:

```bash
# shell quote the given arguments.
function quote {
  # quote each argument, interposing a space each time
  local quoted="$(printf "%q " "$@")"
  # nuke the trailing space
  quoted="${quoted%?}"
  printf "%s" "$quoted"
}

# use `script` to run the given command under a new tty.
function faketty {
  if [[ "$(uname)" == "Darwin" ]]; then
    script -q /dev/null "$@"
  else
    script -qefc "$(quote "$@")" /dev/null
  fi
}
```

Dunno if it's worth it or not for these tests.
