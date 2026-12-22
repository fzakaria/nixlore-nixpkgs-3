From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libtmux: disable tests failing on darwin
Date: Tue, 22 Dec 2026 10:09:35 +0000
Message-ID: <603184.r6457569057@nixpkgs.nixlore.dev>
In-Reply-To: <603184@nixpkgs.nixlore.dev>
References: <603184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603184#pullrequestreview-6457569057
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222100935.1WIxNn4b0n3Db6oOgXIob2lHpihP2eF-LRAmogJy2qI@z>

Changes requested.

Built with `nixpkgs-review` on `aarch64-darwin`. `libtmux` still fails, I had 7 packages that failed to build:

```
$ nix run nixpkgs#nixpkgs-review -- pr 603184
7 packages failed to build:
arsenal python314Packages.libtmux python314Packages.presenterm-export tmuxPlugins.tmux-window-name tmuxp python313Packages.libtmux python313Packages.presenterm-export
```

3 tests fail, on both python3.13 and python3.14:

```
FAILED tests/test_common.py::test_tmux_cmd_timeout_kills_and_reaps_hanging_binary - assert 0 == 1
FAILED tests/test_server.py::test_wedged_server_raises_command_timeout_instead_of_empty[raise_if_dead] - assert 0 == 1
FAILED tests/test_server.py::test_wedged_server_is_alive_returns_false_quietly - assert 0 == 1
=================== 3 failed, 1654 passed, 6 rerun in 48.08s ===================
```

Could you add these 3 tests to the disabled list too? Do they pass on your machine?
