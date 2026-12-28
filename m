From: "teheidoma" <teheidoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] signoz-mcp-server: init at 1.3.0
Date: Mon, 28 Dec 2026 04:11:44 +0000
Message-ID: <608345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608345
X-GitHub-Login: teheidoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228041144.c0AeohSZlG-1HzxEDLGyvoYuObWJRf6UT7uAzr2DtRY@z>


Adds [signoz-mcp-server](https://github.com/SigNoz/signoz-mcp-server): MCP server for SigNoz observability platform.

Release 1.3.0: https://github.com/SigNoz/signoz-mcp-server/releases/tag/v1.3.0

## Things done

Had to override ldflags for check stage, due to tests expecting "dev"



Tested binary with:
```
nix-shell -I nixpkgs=. -p signoz-mcp-server --run 'signoz-mcp-server --version'
signoz-mcp-server version v1.3.0

nix-shell -I nixpkgs=. -p signoz-mcp-server --run 'SIGNOZ_API_KEY=stub SIGNOZ_URL=http://stub.com signoz-mcp-server'
{"timestamp":"2026-12-28T06:06:11.383429286+02:00","level":"INFO","code":{"function":"main.runServer","file":"github.com/SigNoz/signoz-mcp-server/cmd/server/main.go","line":73},"msg":"Starting SigNoz MCP Server","service.version":"v1.3.0","log_level":"info","transport_mode":"stdio"}

nix-shell -I nixpkgs=. -p signoz-mcp-server --run 'SIGNOZ_API_KEY=stub SIGNOZ_URL=http://stub.com TRANSPORT_MODE=http signoz-mcp-server'
{"timestamp":"2026-12-28T06:07:56.59981698+02:00","level":"INFO","code":{"function":"github.com/SigNoz/signoz-mcp-server/internal/mcp-server.(*MCPServer).buildHTTP","file":"github.com/SigNoz/signoz-mcp-server/internal/mcp-server/server.go","line":1582},"msg":"Listening for MCP clients","service.version":"v1.3.0","addr":":9000","mcp_endpoint":"/mcp"}
```

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608345
base-commit: 88e280c41e6266f8de8bc416c75b76b74bced508
