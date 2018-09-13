From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flash player download is broken (404s) again
Date: Thu, 13 Sep 2018 03:22:23 +0000
Message-ID: <46591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46591
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
these paths will be fetched (0.61 MiB download, 2.47 MiB unpacked):
  /nix/store/06dlgkv81i9sgkjvj9l9jniz54xkh46f-nghttp2-1.32.0-dev
  /nix/store/4dkl9cpjdgys7q3dyry5nmsgvl3n8y93-nghttp2-1.32.0-bin
  /nix/store/5f4p2zfhbfhp75m6p29wl4x360c5ld9y-nghttp2-1.32.0
  /nix/store/ncvn44kqw3jcjsfi62n43ki932zyyhps-libssh2-1.8.0-dev
  /nix/store/qdcc6418a2xxlmfamm6ai1rrckxcia7f-mirrors-list
  /nix/store/sp9y40cncwvs6zip70wij05lin95c931-curl-7.61.0-dev
copying path '/nix/store/qdcc6418a2xxlmfamm6ai1rrckxcia7f-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/5f4p2zfhbfhp75m6p29wl4x360c5ld9y-nghttp2-1.32.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ncvn44kqw3jcjsfi62n43ki932zyyhps-libssh2-1.8.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4dkl9cpjdgys7q3dyry5nmsgvl3n8y93-nghttp2-1.32.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/06dlgkv81i9sgkjvj9l9jniz54xkh46f-nghttp2-1.32.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/sp9y40cncwvs6zip70wij05lin95c931-curl-7.61.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/hd40xqh22v2ghkg3k2rn92f5364d58hw-flash_player_npapi_linux.x86_64.tar.gz.drv'...

trying https://fpdownload.adobe.com/get/flashplayer/pdc/30.0.0.154/flash_player_npapi_linux.x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download flash_player_npapi_linux.x86_64.tar.gz from any mirror
```

Seems like Flash Player once again got updated, and they removed the old version. It would be nice to have a mirror somewhere for more permanent access.

### Steps to reproduce

`nix-shell -p flashplayer`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.6-ck1, NixOS, 19.03.git.52b9e64 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46591
