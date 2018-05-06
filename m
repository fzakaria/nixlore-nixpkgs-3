From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setup hooks are polluting NIX_LDFLAGS
Date: Sun, 06 May 2018 20:28:59 +0000
Message-ID: <40046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40046
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that we don't have a good way to stop setup hooks from being run multiple times. For instance, this is the output for gpgme on my computer:

```
-lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -L/nix/store/zl3vsrqfwx4xvxagdrdqav73yl53cxps-libc++-5.0.1/lib -lintl -L/nix/store/15jap16aibnk81idwlf37g91mx8akaqv-gpgme-1.11.1-dev/lib -lintl -lintl -L/nix/store/8rcmp881wmbh18mzrkd9kmjxh2w8cn5z-libgpg-error-1.28/lib -lintl -L/nix/store/dkmxfrzsi0bzg4a4b976ww08243fslbs-glib-2.56.0-dev/lib -lintl -L/nix/store/byjz3zsj2397x4bllp4axqcnc517jdl7-zlib-1.2.11-dev/lib -lintl -L/nix/store/553hwxk54h8z87m4xgga4n8dznd6n8vp-zlib-1.2.11/lib -lintl -L/nix/store/si0g5b52xhrpdd8xjd67xdpskfgfscid-libffi-3.2.1-dev/lib -lintl -L/nix/store/qm51pj3fsvvb34kl7s9p4vvis92vq3ml-libffi-3.2.1/lib -lintl -L/nix/store/s8yvb556vw7l73qzx2wmhc2qmdw972dy-gettext-0.19.8/lib -lintl -L/nix/store/6xismd1mcjqnsj873wmx1fr0p62v13f2-libiconv-osx-10.11.6/lib -lintl -L/nix/store/7cb7305cliycr62pkcc8yzpjl50jncad-glib-2.56.0/lib -lintl -lintl -L/nix/store/yr6dzd26vd5crjfczv5w5kpw0g3la7qg-libassuan-2.5.1/lib -lintl -L/nix/store/8ipd3lbwabrxwbm1f7sxi8xj54sn0a44-pth-2.0.7/lib -lintl -L/nix/store/6ilwnfqar3k2vx9baazzagbfh25xgcfg-gpgme-1.11.1/lib -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -L/nix/store/zl3vsrqfwx4xvxagdrdqav73yl53cxps-libc++-5.0.1/lib -lintl -L/nix/store/15jap16aibnk81idwlf37g91mx8akaqv-gpgme-1.11.1-dev/lib -lintl -lintl -L/nix/store/8rcmp881wmbh18mzrkd9kmjxh2w8cn5z-libgpg-error-1.28/lib -lintl -L/nix/store/dkmxfrzsi0bzg4a4b976ww08243fslbs-glib-2.56.0-dev/lib -lintl -L/nix/store/byjz3zsj2397x4bllp4axqcnc517jdl7-zlib-1.2.11-dev/lib -lintl -L/nix/store/553hwxk54h8z87m4xgga4n8dznd6n8vp-zlib-1.2.11/lib -lintl -L/nix/store/si0g5b52xhrpdd8xjd67xdpskfgfscid-libffi-3.2.1-dev/lib -lintl -L/nix/store/qm51pj3fsvvb34kl7s9p4vvis92vq3ml-libffi-3.2.1/lib -lintl -L/nix/store/s8yvb556vw7l73qzx2wmhc2qmdw972dy-gettext-0.19.8/lib -lintl -L/nix/store/6xismd1mcjqnsj873wmx1fr0p62v13f2-libiconv-osx-10.11.6/lib -lintl -L/nix/store/7cb7305cliycr62pkcc8yzpjl50jncad-glib-2.56.0/lib -lintl -lintl -L/nix/store/yr6dzd26vd5crjfczv5w5kpw0g3la7qg-libassuan-2.5.1/lib -lintl -L/nix/store/8ipd3lbwabrxwbm1f7sxi8xj54sn0a44-pth-2.0.7/lib -lintl -L/nix/store/6ilwnfqar3k2vx9baazzagbfh25xgcfg-gpgme-1.11.1/lib -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -L/nix/store/zl3vsrqfwx4xvxagdrdqav73yl53cxps-libc++-5.0.1/lib -lintl -L/nix/store/15jap16aibnk81idwlf37g91mx8akaqv-gpgme-1.11.1-dev/lib -lintl -lintl -L/nix/store/8rcmp881wmbh18mzrkd9kmjxh2w8cn5z-libgpg-error-1.28/lib -lintl -L/nix/store/dkmxfrzsi0bzg4a4b976ww08243fslbs-glib-2.56.0-dev/lib -lintl -L/nix/store/byjz3zsj2397x4bllp4axqcnc517jdl7-zlib-1.2.11-dev/lib -lintl -L/nix/store/553hwxk54h8z87m4xgga4n8dznd6n8vp-zlib-1.2.11/lib -lintl -L/nix/store/si0g5b52xhrpdd8xjd67xdpskfgfscid-libffi-3.2.1-dev/lib -lintl -L/nix/store/qm51pj3fsvvb34kl7s9p4vvis92vq3ml-libffi-3.2.1/lib -lintl -L/nix/store/s8yvb556vw7l73qzx2wmhc2qmdw972dy-gettext-0.19.8/lib -lintl -L/nix/store/6xismd1mcjqnsj873wmx1fr0p62v13f2-libiconv-osx-10.11.6/lib -lintl -L/nix/store/7cb7305cliycr62pkcc8yzpjl50jncad-glib-2.56.0/lib -lintl -lintl -L/nix/store/yr6dzd26vd5crjfczv5w5kpw0g3la7qg-libassuan-2.5.1/lib -lintl -L/nix/store/8ipd3lbwabrxwbm1f7sxi8xj54sn0a44-pth-2.0.7/lib -lintl -L/nix/store/6ilwnfqar3k2vx9baazzagbfh25xgcfg-gpgme-1.11.1/lib -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -lintl -L/nix/store/zl3vsrqfwx4xvxagdrdqav73yl53cxps-libc++-5.0.1/lib -lintl -L/nix/store/15jap16aibnk81idwlf37g91mx8akaqv-gpgme-1.11.1-dev/lib -lintl -lintl -L/nix/store/8rcmp881wmbh18mzrkd9kmjxh2w8cn5z-libgpg-error-1.28/lib -lintl -L/nix/store/dkmxfrzsi0bzg4a4b976ww08243fslbs-glib-2.56.0-dev/lib -lintl -L/nix/store/byjz3zsj2397x4bllp4axqcnc517jdl7-zlib-1.2.11-dev/lib -lintl -L/nix/store/553hwxk54h8z87m4xgga4n8dznd6n8vp-zlib-1.2.11/lib -lintl -L/nix/store/si0g5b52xhrpdd8xjd67xdpskfgfscid-libffi-3.2.1-dev/lib -lintl -L/nix/store/qm51pj3fsvvb34kl7s9p4vvis92vq3ml-libffi-3.2.1/lib -lintl -L/nix/store/s8yvb556vw7l73qzx2wmhc2qmdw972dy-gettext-0.19.8/lib -lintl -L/nix/store/6xismd1mcjqnsj873wmx1fr0p62v13f2-libiconv-osx-10.11.6/lib -lintl -L/nix/store/7cb7305cliycr62pkcc8yzpjl50jncad-glib-2.56.0/lib -lintl -lintl -L/nix/store/yr6dzd26vd5crjfczv5w5kpw0g3la7qg-libassuan-2.5.1/lib -lintl -L/nix/store/8ipd3lbwabrxwbm1f7sxi8xj54sn0a44-pth-2.0.7/lib -lintl -L/nix/store/6ilwnfqar3k2vx9baazzagbfh25xgcfg-gpgme-1.11.1/lib -lintl -lintl
```

I don't understand why the setup hook is being run so many times, but it is definitely not good. Is there a way to ensure ```addEnvHooks``` is only run once? Otherwise we may need to add a flag like ```HAS_ADDED_LINTL```.

Current packages adding ldflags:

- libiconv
- gettext (libintl)
- musl-fts
- netbsd.compat

/cc @ericson2314 @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40046
