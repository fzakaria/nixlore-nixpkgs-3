From: "michas2" <michas2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Maven does not respect $JAVA_HOME
Date: Fri, 13 Dec 2019 23:16:05 +0000
Message-ID: <75630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75630
X-GitHub-Login: michas2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Maven has a hard dependency to the `jdk` package, which refers to openjdk8.

The [builder](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/apache-maven/builder.sh#L8) then uses `--set JAVA_HOME "$jdk"` to hardcode that java-Version to the `mvn` command.

It is therefore not even possible to choose a different jdk using something like `JAVA_HOME=... mvn`.

Therefore it seems not possible to build some maven projects that depend on newer features like the `-release` flag of newer jdk versions.

**Expected behavior**

There should be some easy way to specify which jdk to use.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.63, NixOS, 20.03pre204199.3140fa89c51 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre204199.3140fa89c51"`
 - channels(michas): `"nixos-20.03pre204199.3140fa89c51"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75630
