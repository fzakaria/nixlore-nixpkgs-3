From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terminator terminal application breaks $PATH in nix
Date: Sat, 19 Aug 2023 06:28:05 +0000
Message-ID: <47290.c1684856611@nixpkgs.nixlore.dev>
In-Reply-To: <47290@nixpkgs.nixlore.dev>
References: <47290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47290#issuecomment-1684856611
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that seems like the same issue. Problem is that it isn't straightforward to solve properly.

If you want a slightly hacky workaround, some of the discussions on the equivalent kitty bug I linked above may help. Basically just use your shell init script to clean the terminator-only bits from `PATH`.

Something like:
```bash
if [ "$(basename "$(readlink "/proc/$PPID/exe")")" -eq "terminator" ]; then
    PATH=$(echo "$PATH" | sed 's/\/nix\/store\/[a-zA-Z._0-9-]\+\/bin:\?//g' | sed 's/:$//')
fi
```
Should do the trick, I think. In very rare cases, this won't quite work right, such as if you start terminator from inside a `nix-shell`, in which case it will obliterate the shell's `PATH` additions, but it's pretty tough to get around that limitation here, and it's probably not a big issue.

EDIT: scratch that, I'm being silly. `exe` will point to python, not terminator itself... you'd probably have to analyze `cmdline` to get a proper distinction. Like so:
```bash
if egrep -zxq '/nix/store/[0-9a-z]+-terminator-[0-9.]+/bin/.terminator-wrapped' "/proc/$PPID/cmdline"; then
    PATH=$(echo "$PATH" | sed 's/\/nix\/store\/[a-zA-Z._0-9-]\+\/bin:\?//g' | sed 's/:$//')
fi
```
