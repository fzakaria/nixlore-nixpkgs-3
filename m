From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imag: init at 0.10.0
Date: Tue, 26 May 2020 15:10:12 +0000
Message-ID: <77362.c634086477@nixpkgs.nixlore.dev>
In-Reply-To: <77362@nixpkgs.nixlore.dev>
References: <77362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77362#issuecomment-634086477
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was trying my hand on packaging imag 0.10.1, which simplifies things since the `Cargo.lock` is distributed in the release (Thank you!), and after some debugging, I think I know why a lot tests are failing (more than just the linking ones from my experience).

Because the build is started from the nix daemon, it does not have a controlling tty, and it is a design choice in imag tools to treat stdin as a list of arguments if any, else use the provided command line arguments. Because imag uses the `atty` library to check if there is something in stdin, this leads to problems in basically every test that uses the command lines (i.e. ui tests).

For example, the [`test_grepping_not_available_string`](https://git.sr.ht/~matthiasbeyer/imag/tree/v0.10.1/tests/ui/src/imag_grep.rs#L62-86) does basically this as setup:

```sh
imag-init --path $TMP_RTP
imag-create --rtp $TMP_RTP something
```

but `imag-create` sees that stdin is not a tty, and assumes it will be given the list of ids to create in stdin, and ignores `something`.

Possible solutions off the top of my head:

- Change the behavior upstream to either:
  - Check that reading from stdin gives an empty string
  - Use both stdin and the command line as arguments
- Disable every UI tests, and other tests that uses the CLI
- Somehow create a (fake?) controlling TTY in the check phase (did a quick search in nixpkgs, and didn't find anything)

Here is my derivation file for reference:
https://gist.github.com/minijackson/096430eb6a4d0f70da12571a62d500fc

N.B.: Thank god `strace` exists in this world.
