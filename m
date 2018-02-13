From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vault does not honour macOS keychain certificate authorisations
Date: Tue, 13 Feb 2018 15:03:26 +0000
Message-ID: <34934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34934
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As it stands on macOS, the way the `vault` package is being built means it doesn't honour certificate authorisations handled by the system keychain.

### Steps to reproduce
- Have a Vault instance set up listening on an SSL socket, with a custom cert  
- Ensure root certificate for custom cert is installed in macOS keychain and set to 'Always trust'  
- set `VAULT_ADDR` to the `HTTPS` endpoint of said Vault instance  
- Run any `vault` command that interacts with the remote server (`vault status` for example)  

### Expected behaviour
As with the precompiled binaries available at `releases.hashicorp.com/vault`, the resulting binary should honour any custom certificates installed and authorised in the system keychain and be able to establish a TLS session with the remote server.

## Technical details
### System info
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(cmacrae): `"nixpkgs-17.09pre117256.e18442d4662, nixpkgs-unstable-18.03pre127302.e860b651d6e, darwin"`
 - channels(root): `"nixpkgs-18.03pre126798.42b9b8f7c86"`
 - nixpkgs: `/Users/cmacrae/.nix-defexpr/channels/nixpkgs`
```
## Notes
I'm afraid my knowledge of how to approach any sort of resolution for this is practically nonexistent; however, I'm more than happy to help if anyone is able to offer a guiding hand.  

Thanks in advance for any help on this!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34934
