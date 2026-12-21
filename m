From: "otakutyrant" <otakutyrant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: remove ncurses.dev from the wrapper PATH
Date: Mon, 21 Dec 2026 10:29:08 +0000
Message-ID: <605411.c7909119271@nixpkgs.nixlore.dev>
In-Reply-To: <605411@nixpkgs.nixlore.dev>
References: <605411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605411#issuecomment-7909119271
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[#66817](https://github.com/NixOS/nixpkgs/pull/66817) · [b1ac3587cd](https://github.com/NixOS/nixpkgs/commit/b1ac3587cdede0f7729beb52352e9e39b3ba4619) · [#66583](https://github.com/NixOS/nixpkgs/issues/66583)

> `infocmp` from `ncruses.dev` is needed to copy kitty's terminfo e.g. to a remote server

[c7fbf93ecc](https://github.com/NixOS/nixpkgs/commit/c7fbf93ecc8d009c0b1598fb443fb3088b6489a8) · [ncurses/default.nix#L248](https://github.com/NixOS/nixpkgs/blob/27742d4820387ca309030526a16769df87794698/pkgs/development/libraries/ncurses/default.nix#L248)

```sh
moveToOutput "bin/infocmp" "$out"
```

[kitty v0.51.1](https://github.com/kovidgoyal/kitty/tree/v0.51.1) · x86_64-linux

```console
$ ls /nix/store/2p7vp9456gk5dm1m2ndna3lgm7px6h8r-ncurses-6.6-dev/bin | get name | path basename | to nuon
[ncurses-config, "ncursesw6-config", toe]
$ rg -n 'infocmp|\btoe\b|ncurses(w6)?-config' kitty kittens tools shell-integration | complete
╭───────────┬───╮
│ stdout    │   │
│ stderr    │   │
│ exit_code │ 1 │
╰───────────┴───╯
```

[kittens/ssh/main.go#L386-L388](https://github.com/kovidgoyal/kitty/blob/v0.51.1/kittens/ssh/main.go#L386-L388)

```go
err = add_entries(path.Join("home", ".terminfo"), shell_integration.Data()["terminfo/kitty.terminfo"])
```
```go
err = add_entries(path.Join("home", ".terminfo", "x"), shell_integration.Data()["terminfo/x/"+kitty.DefaultTermName])
```

[shell-integration/ssh/bootstrap.py#L160-L189](https://github.com/kovidgoyal/kitty/blob/v0.51.1/shell-integration/ssh/bootstrap.py#L160-L189)

```python
tic = shutil.which('tic')
```

Assisted-by: OpenAI Codex (GPT-6)
