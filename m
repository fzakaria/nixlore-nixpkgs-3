From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use `systemd-run` for `nixos-container run` again
Date: Thu, 26 Mar 2020 16:53:32 +0000
Message-ID: <83432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83432
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

In #83392 I had to revert 7cb100b6833e020d4a4b25c3766cfde507e763e6 which used `systemd-run` for `nixos-container run` as a first step towards unprivileged containers.

The problem is that when deploying a `nixos-container` e.g. using the [`container`-backend](https://github.com/PsyanticY/nixops-container) from `nixops`, the backend will run `nixos-container run -- [...] switch-to-configuration` on the container's host which will reload `systemd`. This will make the `systemd-run` call hanging due to the reload and the deployment never finishes, also the new configuration is never activated.

See also https://github.com/NixOS/nixpkgs/pull/67332#issuecomment-604145869

cc @worldofpeace @arianvp @uvNikita

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83432
