From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnutls-kdh-1.0.drv doesn't build
Date: Sun, 27 Oct 2019 21:19:17 +0000
Message-ID: <72123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72123
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

See the [attached log](https://github.com/NixOS/nixpkgs/files/3776432/build.log); the relevant issue seems to be here:

```text
aes-padlock.c:96:29: error: 'struct aes_ctx' has no member named 'keys'; did you mean 'key_size'?
   memcpy(pce->ks.rd_key, nc.keys, sizeof(nc.keys));
                             ^~~~
                             key_size
aes-padlock.c:96:45: error: 'struct aes_ctx' has no member named 'keys'; did you mean 'key_size'?
   memcpy(pce->ks.rd_key, nc.keys, sizeof(nc.keys));
                                             ^~~~
                                             key_size
aes-padlock.c:97:22: error: 'struct aes_ctx' has no member named 'rounds'
   pce->ks.rounds = nc.rounds;
                      ^
```

Most of [my configuration](https://gitlab.com/victor-engmark/root/blob/b586ec1cf0606b9c558061b81020fde0b44533d2/configuration.nix) is online verbatim.

**To Reproduce**
Steps to reproduce the behavior:
1. `sudo nixos-rebuild switch --upgrade`

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.78, NixOS, 20.03pre196725.94500c93dc2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre198214.4cd2cb43fb3"`
 - channels(username): `"nixpkgs-20.03pre193309.c4196cca9ac"`
 - nixpkgs: `/home/username/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72123
