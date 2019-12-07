From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim-unwrapped: ease hacking/development
Date: Sat, 07 Dec 2019 22:53:03 +0000
Message-ID: <75164.c562893834@nixpkgs.nixlore.dev>
In-Reply-To: <75164@nixpkgs.nixlore.dev>
References: <75164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75164#issuecomment-562893834
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hum I guess I can still improve things to run more tests:
```
[==========] 3902 tests from 328 test files ran. (145522.45 ms total)
[  PASSED  ] 3882 tests.
[ SKIPPED  ] 20 tests, listed below:
[ SKIPPED  ] test/functional/api/server_requests_spec.lua @ 148: server -> client requests and notifications interleaved will close connection if not properly synchronized
[ SKIPPED  ] test/functional/api/server_requests_spec.lua @ 326: server -> client connecting to another (peer) nvim via ipv6 address
test/functional/api/server_requests_spec.lua:331: no ipv6 stack
[ SKIPPED  ] test/functional/core/channels_spec.lua @ 31: channels can connect to socket
[ SKIPPED  ] test/functional/core/job_spec.lua @ 729: jobs exit event follows stdout, stderr
[ SKIPPED  ] test/functional/eval/backtick_expansion_spec.lua @ 39: backtick expansion with shell=fish
test/functional/eval/backtick_expansion_spec.lua:41: missing "fish" command
[ SKIPPED  ] test/functional/eval/interrupt_spec.lua @ 16: List support code does not actually allows interrupting with just got_int
[ SKIPPED  ] test/functional/lua/treesitter_spec.lua @ 33: treesitter API with C parser works
test/functional/lua/treesitter_spec.lua:33: TREE_SITTER_PATH not set, skipping treesitter parser tests
[ SKIPPED  ] test/functional/normal/langmap_spec.lua @ 243: 'langmap' Translates modified keys correctly
[ SKIPPED  ] test/functional/normal/langmap_spec.lua @ 249: 'langmap' handles multi-byte characters
[ SKIPPED  ] test/functional/normal/langmap_spec.lua @ 259: 'langmap' handles multibyte mappings
[ SKIPPED  ] test/functional/options/keymap_spec.lua @ 190: 'keymap' / :lmap mappings not applied to macro replay of :lnoremap
[ SKIPPED  ] test/functional/plugin/lsp/lsp_spec.lua @ 462: Language Client API basic_init test should check the body and didChange incremental
[ SKIPPED  ] test/functional/plugin/lsp/lsp_spec.lua @ 510: Language Client API basic_init test should check the body and didChange incremental normal mode editting
[ SKIPPED  ] test/functional/provider/nodejs_spec.lua @ 12: Missing nodejs host, or nodejs version is too old.
[ SKIPPED  ] test/functional/provider/python3_spec.lua @ 19: Python 3 (or the pynvim module) is broken/missing
[ SKIPPED  ] test/functional/provider/python_spec.lua @ 27: Python 2 (or the pynvim module) is broken/missing
[ SKIPPED  ] test/functional/provider/ruby_spec.lua @ 27: Missing neovim RubyGem.
[ SKIPPED  ] test/functional/terminal/tui_spec.lua @ 1329: TUI 't_Co' (terminal colors) TERM=interix uses 8 colors
[ SKIPPED  ] test/functional/ui/float_spec.lua @ 1389: floatwin with ext_multigrid supports second UI without multigrid
[ SKIPPED  ] test/functional/ui/messages_spec.lua @ 1050: ui/msg_puts_printf output multibyte characters correctly
test/functional/ui/messages_spec.lua:1068: Locale ja_JP.UTF-8 not supported
```
