From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Top-level nodejs refers to v8_x while nodePackages refers to v10_x
Date: Tue, 16 Apr 2019 09:19:02 +0000
Message-ID: <59693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59693
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The top-level `nodejs` and `nodePackages` derivations refer to different versions of NodeJS: `nodejs` refers to v8_x while `nodePackages` refers to v10_x. This is quite unexpected, resulting in different versions of `node` being installed in the store, and any build steps executed under a different version of node than the version that's used by any app using `nodejs`.

### Steps to reproduce
```
$ nix-shell -p nodePackages.semver --run 'head -n1 $(which semver)'
#!/nix/store/6kgbp0s5xbh804y70r68b7i1731k9qdj-nodejs-10.15.3/bin/node

$ nix-shell -p nodejs --run 'node -v; which node'
v8.15.1
/nix/store/frfh2z87rzpgkz9d3pscff9lc3pgbf8m-nodejs-8.15.1/bin/node
```

Expected: the same nodejs interpreter should be referenced in both cases.

## Technical details

The two different declarations can be found at https://github.com/NixOS/nixpkgs/blob/03602567179b22e2744b7dfffefbfbe54ff630e7/pkgs/top-level/all-packages.nix#L4032

https://github.com/NixOS/nixpkgs/blob/03602567179b22e2744b7dfffefbfbe54ff630e7/pkgs/top-level/all-packages.nix#L4062

Ideally this is done like `python` / `pythonPackages`, where `pythonPackages` merely refers to `python.pkgs`.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.5.0, macOS 10.14.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(llunesu): `"nixpkgs-19.09pre174594.0c0954781e2"`
 - nixpkgs: `/Users/llunesu/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59693
