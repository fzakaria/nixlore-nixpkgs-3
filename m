From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?weechat-matrix-bridge:_fails_to_load_with_=E2=80=9Cundefined_sy?= =?utf-8?q?mbol:_lua=5Fobjlen=E2=80=9D?=
Date: Mon, 22 Jul 2019 16:37:33 +0000
Message-ID: <65271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65271
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When running a version of Weechat that has the weechat-matrix-bridge script “built in,” Weechat gives the following errors on startup:

```
lua: loading script "/nix/store/962z42i4kxmb1r4bb75lfqbs5xdc122g-weechat-matrix-bridge-2018-11-19/share/matrix.lua"
lua: unable to execute file "/nix/store/962z42i4kxmb1r4bb75lfqbs5xdc122g-weechat-matrix-bridge-2018-11-19/share/matrix.lua"
lua: error: error loading module 'cjson' from file '/nix/store/962z42i4kxmb1r4bb75lfqbs5xdc122g-weechat-matrix-bridge-2018-11-19/lib/cjson.so':
/nix/store/962z42i4kxmb1r4bb75lfqbs5xdc122g-weechat-matrix-bridge-2018-11-19/lib/cjson.so: undefined symbol: lua_objlen
```

The Matrix features like `/matrix ...` are unavailable.

**To Reproduce**

1. Have a config.nix that looks like this:

       { pkgs }:
       
       {
         packageOverrides = pkgs: {
           myWeechat = pkgs.weechat.override {
             configure = { availablePlugins, ... }: {
               plugins = with availablePlugins; [ lua ];
               scripts = with pkgs.weechatScripts; [ weechat-matrix-bridge ];
             };
           };
       }

2. Install the customized weechat with `nix-env -i -A nixpkgs.myWeechat`
3. Run `weechat`

**Expected behavior**

Weechat launches and the Matrix script is loaded successfully.

**Additional info**

Running the customized version of Weechat and loading the script manually with `/script load /nix/store/962z42i4kxmb1r4bb75lfqbs5xdc122g-weechat-matrix-bridge-2018-11-19/share/matrix.lua` gives the same error message.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-151-generic, Ubuntu, 16.04.6 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(bdesham): `"nixpkgs-19.09pre185473.31c38894c90"`
 - nixpkgs: `/home/bdesham/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: weechat-matrix-bridge
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65271
