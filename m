From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC] Idea: separate directory for each node package instead of using single `node-packages.nix`
Date: Mon, 07 Aug 2017 11:46:45 +0000
Message-ID: <28009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28009
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A single package add to `pkgs/development/node-packages/node-packages-v6.json` (and/or `node-packages-v4.json`) produce large diff of following files

    pkgs/development/node-packages/node-packages-v4.nix
    pkgs/development/node-packages/node-packages-v6.nix

for some example, see #23771 #25770 #26018

I have this idea while try to install `jsonlint` (#27952)

* create a new directory
* create `default.nix` using `node2nix`

    $ echo '["jsonlint"]' > in.json && node2nix -i in.json
    info attempt registry request try #1 at 6:14:48 PM
    http request GET http://registry.npmjs.org/jsonlint
    http 200 http://registry.npmjs.org/jsonlint
    --truncated--

* build `default.nix`

    $ nix-build -A jsonlint
    /nix/store/6rcbjvrqrq0ybqdjyrhzp68wdxyp3xiv-node-jsonlint-1.6.2

    $ ./result/bin/jsonlint --version
    1.6.2

---

I think this work flow might be able to adapt but I don't really sure if it is possible.

Instead of using `pkgs/development/node-packages/generate.sh` to generate all node packages to single nix file; the output of process would be like this for `jsonlint`

    /nix/nixpkgs/pkgs/development/node-packages/jsonlint/default.nix

with `jsonlint = callPackage ...` declared in central `node-packages.nix`

---

Any idea?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28009
