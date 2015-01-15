From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit is non-deterministic when given leaveDotGit = true and fetchSubmodules = false
Date: Thu, 15 Jan 2015 01:35:59 +0000
Message-ID: <5777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5777
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-prefetch-git` is non-deterministic if given both `leaveDotGit = true` and `fetchSubmodules = false`.

Here are a couple runs back-to-back:

```
~/src/nixpkgs (pleasant-ruby) λ nix-prefetch-git https://github.com/bundler/bundler.git a2343c9eabf5403d8ffcbca4dea33d18a60fc157 --hash sha256 --leave-dotGit 2>/dev/null
git revision is a2343c9eabf5403d8ffcbca4dea33d18a60fc157
d77a4f6c4f57af463bb481c9ea54ad059434e79f7fbfdd4b5a7f71208f2e8383

~/src/nixpkgs (pleasant-ruby) λ nix-prefetch-git https://github.com/bundler/bundler.git a2343c9eabf5403d8ffcbca4dea33d18a60fc157 --hash sha256 --leave-dotGit 2>/dev/null
git revision is a2343c9eabf5403d8ffcbca4dea33d18a60fc157
2816a1f50ec43a30c2c01f9e4ac4121f2b6f07e5d5abf2191b960d8865eb8afb

~/src/nixpkgs (pleasant-ruby) λ nix-prefetch-git https://github.com/bundler/bundler.git a2343c9eabf5403d8ffcbca4dea33d18a60fc157 --hash sha256 --leave-dotGit 2>/dev/null
git revision is a2343c9eabf5403d8ffcbca4dea33d18a60fc157
ddc4ae29374585987a1e6cf0a8e66ba96bb690bd474a887caef2dce0b3b0f9a7
```

However, when I make this `leaveDotGit = true` and `fetchSubmodules = true`:

```
~/src/nixpkgs (pleasant-ruby) λ nix-prefetch-git https://github.com/bundler/bundler.git a2343c9eabf5403d8ffcbca4dea33d18a60fc157 --hash sha256 --leave-dotGit --fetch-submodules 2>/dev/null
git revision is a2343c9eabf5403d8ffcbca4dea33d18a60fc157
34caf39724cfa72a136869d97aa74eacca9f9fb16a1e335e7fa6158aad38f1e4

~/src/nixpkgs (pleasant-ruby) λ nix-prefetch-git https://github.com/bundler/bundler.git a2343c9eabf5403d8ffcbca4dea33d18a60fc157 --hash sha256 --leave-dotGit --fetch-submodules 2>/dev/null
git revision is a2343c9eabf5403d8ffcbca4dea33d18a60fc157
34caf39724cfa72a136869d97aa74eacca9f9fb16a1e335e7fa6158aad38f1e4

~/src/nixpkgs (pleasant-ruby) λ nix-prefetch-git https://github.com/bundler/bundler.git a2343c9eabf5403d8ffcbca4dea33d18a60fc157 --hash sha256 --leave-dotGit --fetch-submodules 2>/dev/null
git revision is a2343c9eabf5403d8ffcbca4dea33d18a60fc157
34caf39724cfa72a136869d97aa74eacca9f9fb16a1e335e7fa6158aad38f1e4
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5777
