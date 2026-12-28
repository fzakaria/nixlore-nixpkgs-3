From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container: 1.5.0 -> 1.8.0
Date: Mon, 28 Dec 2026 22:52:08 +0000
Message-ID: <608693.c8166918038@nixpkgs.nixlore.dev>
In-Reply-To: <608693@nixpkgs.nixlore.dev>
References: <608693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608693#issuecomment-8166918038
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228225208.9-D5p9FbNZD3yVrxgjwBRpmG2iFk8wIIiGaMnPxRjO0@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608693`
Commit: `9927879de14b4f18dc4c7123590038db43af12c8`

---
### `aarch64-darwin`

  ✅ 1 package built:

- container

---
```console
$ diff <(pkgutil --payload-files ~/Downloads/container-installer-unsigned.pkg | tail -n +2 | sort) <(find results/container-aarch64-darwin/ | tail -n +2 | sed 's|results/container-aarch64-darwin/|./|' | sort) | tail -n +3
```
```diff
@@ -1,8 +1,8 @@
 ./bin
+./bin/.container-apiserver-wrapped
+./bin/.container-wrapped
 ./bin/container
 ./bin/container-apiserver
-./bin/uninstall-container.sh
-./bin/update-container.sh
 ./libexec
 ./libexec/container
 ./libexec/container/plugins
@@ -23,7 +23,6 @@
 ./libexec/container/plugins/cluster/bin/cluster
 ./libexec/container/plugins/cluster/config.toml
 ./libexec/container/plugins/cluster/resources
-./libexec/container/plugins/cluster/resources/cluster-shim
 ./libexec/container/plugins/cluster/resources/kindnet.yaml
 ./libexec/container/plugins/container-core-clusters
 ./libexec/container/plugins/container-core-clusters/bin
@@ -47,3 +46,13 @@
 ./libexec/container/plugins/machine-apiserver/config.toml
 ./libexec/container/plugins/machine-apiserver/resources
 ./libexec/container/plugins/machine-apiserver/resources/init
+./share
+./share/bash-completion
+./share/bash-completion/completions
+./share/bash-completion/completions/container.bash
+./share/fish
+./share/fish/vendor_completions.d
+./share/fish/vendor_completions.d/container.fish
+./share/zsh
+./share/zsh/site-functions
+./share/zsh/site-functions/_container
```
