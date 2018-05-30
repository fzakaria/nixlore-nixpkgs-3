From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Idea Ultimate download fails with 403
Date: Wed, 30 May 2018 19:50:29 +0000
Message-ID: <41282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41282
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Idea Ultimate download fails with 403 error. It seems we need to update it, because they don't server old versions long enough.

### Steps to reproduce

```
% nix-env -iA nixpkgs.idea.idea-ultimate                                                                                                                                 
installing 'idea-ultimate-2018.1'
these derivations will be built:
  /nix/store/hn7lylbpq0bnbx8vi1627d9hmvskmyzf-ideaIU-2018.1-no-jdk.tar.gz.drv
  /nix/store/ass43bbsrzigcvg38009vczp017syg47-idea-ultimate-2018.1.drv
building '/nix/store/hn7lylbpq0bnbx8vi1627d9hmvskmyzf-ideaIU-2018.1-no-jdk.tar.gz.drv'...

trying https://download.jetbrains.com/idea/ideaIU-2018.1-no-jdk.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   154  100   154    0     0    911      0 --:--:-- --:--:-- --:--:--   911
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 403 Forbidden
error: cannot download ideaIU-2018.1-no-jdk.tar.gz from any mirror
builder for '/nix/store/hn7lylbpq0bnbx8vi1627d9hmvskmyzf-ideaIU-2018.1-no-jdk.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/ass43bbsrzigcvg38009vczp017syg47-idea-ultimate-2018.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ass43bbsrzigcvg38009vczp017syg47-idea-ultimate-2018.1.drv' failed
```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.41, NixOS, 18.03.132405.ee80654b526 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(pascal): `"nixpkgs-18.03.132536.fdb5ba4cdf9"`
 - channels(root): `"nixos-18.03.132405.ee80654b526"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs

cc @Mic92 @kirelagin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41282
