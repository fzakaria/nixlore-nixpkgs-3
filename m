From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Evolution_doesn=E2=80=99t_see_installed_Aspell_dictionaries?=
Date: Mon, 09 Oct 2017 19:36:04 +0000
Message-ID: <28815.c335264362@nixpkgs.nixlore.dev>
In-Reply-To: <28815@nixpkgs.nixlore.dev>
References: <28815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28815#issuecomment-335264362
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some details:

`ASPELL_CONF` is read by [Config.read_in_settings](https://github.com/GNUAspell/aspell/blob/rel-0.60.6.1/common/config.cpp#L1266), which is not consistently used in the `libaspell` API, especially not when listing dictionaries. The `aspell` binary always calls `read_in_settings` at start. So the `ASPELL_CONF` is partially broken in the `aspell` upstream.
