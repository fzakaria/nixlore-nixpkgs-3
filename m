From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using PROMP_COMMAND in programs.bash.promptInit stopped working in vte terminals
Date: Fri, 23 Aug 2019 00:14:04 +0000
Message-ID: <67312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67312
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the changes in https://github.com/NixOS/nixpkgs/pull/66990 my bash prompt stopped working. It is set in `configuration.nix` with `programs.bash.promptInit`. It sets the environment variable `PROMPT_COMMAND`.

It happens that `${pkgs.vte}/etc/profile.d/vte.sh`, now automatically run for vte terminals, also sets `PROMPT_COMMAND`,  but does not preserve any previous value it may have. As a consequence the setting done in `programs.bash.promptInit` is discarded by `${pkgs.vte}/etc/profile.d/vte.sh`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67312
