From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpak SSL Certificate problem
Date: Thu, 12 Mar 2020 16:55:11 +0000
Message-ID: <82422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82422
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Flatpak app using SSL don't work on NixOS 20.03. Continue of discussion from https://github.com/NixOS/nixpkgs/pull/80698

Example error:

Discord:
[WebContents] did-fail-load -202 ERR_CERT_AUTHORITY_INVALID retry in 20000 ms
Steam:
[0312/163655.227845:ERROR:ssl_client_socket_impl.cc(935)] handshake failed; returned -1, SSL error code 1, net_error -202
[0312/163655.700394:ERROR:cert_verify_proc_nss.cc(1011)] CERT_PKIXVerifyCert for steam-chat.com failed err=-8172
[0312/163655.700678:ERROR:ssl_client_socket_impl.cc(935)] handshake failed; returned -1, SSL error code 1, net_error -202

Maybe related https://github.com/NixOS/nixpkgs/issues/81284?
**To Reproduce**
Steps to reproduce the behavior:
1.Enable Flatpak.
2. Install Steam.
3. Run in.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.8, NixOS, 20.03beta529.da92e0566d1 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta529.da92e0566d1"`
 - channels(piotrek): `"home-manager, nixos-20.03beta529.da92e0566d1, nixos-unstable-20.09pre215947.82b54d49066"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82422
