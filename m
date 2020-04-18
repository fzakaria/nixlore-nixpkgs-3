From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lektor: JavaScript files (and maybe other "static" files) missing
Date: Sat, 18 Apr 2020 02:28:05 +0000
Message-ID: <85476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85476
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Lektor admin interface doesn't work due to missing JavaScript files

**To Reproduce**
Steps to reproduce the behavior:
1. Change into a fresh dir:
    ```bash
    cd $(mktemp -d)
    ```
2. Create a new Lektor project
    ```bash
    lektor quickstart --name 'my Lektor project' --path my-lektor-project
    ```
    (Accept the default settings by pressing `↵ Enter` each time.)
3. Change into the new project dir and run the project:
    ```bash
    cd my-lektor-project/
    lektor serve
    ```
4. Open the resulting website by directing your browser to http://localhost:5000/
5. Click the pen icon at the top right or direct your browser to http://localhost:5000/admin/

**Expected behavior**

The admin interface appears and lets you edit the page content.
screenshot from documentation
> ![](https://www.getlektor.com/docs/quickstart/admin.png)
> See https://www.getlektor.com/docs/quickstart/

**Observed behavior**
The Browser only displays
> Loading Interface ...

The Developer Tools console lists several `404 NOT FOUND` errors:
```
[Exception... "Favicon at "http://localhost:5000/favicon.ico" failed to load: NOT FOUND."  nsresult: "0x80004005 (NS_ERROR_FAILURE)"  location: "JS frame :: resource:///modules/FaviconLoader.jsm :: onStopRequest :: line 227"  data: no] FaviconLoader.jsm:227:22
debuggee `resource://devtools/shared/base-loader.js:373' would run builtin-modules.js:221:11
GEThttp://localhost:5000/admin/
[HTTP/1.0 200 OK 4ms]

GEThttp://localhost:5000/admin/static/gen/styles.css
[HTTP/1.0 404 NOT FOUND 2ms]

GEThttp://localhost:5000/admin/static/gen/vendor.js
[HTTP/1.0 404 NOT FOUND 3ms]

GEThttp://localhost:5000/admin/static/gen/app.js
[HTTP/1.0 404 NOT FOUND 4ms]

GEThttp://localhost:5000/admin/static/gen/vendor.js
[HTTP/1.0 404 NOT FOUND 3ms]

GEThttp://localhost:5000/admin/static/gen/app.js
[HTTP/1.0 404 NOT FOUND 3ms]

GEThttp://localhost:5000/favicon.ico
[HTTP/1.0 404 NOT FOUND 0ms]

[Exception... "Favicon at "http://localhost:5000/favicon.ico" failed to load: NOT FOUND."  nsresult: "0x80004005 (NS_ERROR_FAILURE)"  location: "JS frame :: resource:///modules/FaviconLoader.jsm :: onStopRequest :: line 227"  data: no] FaviconLoader.jsm:227:22
```
**Screenshots**
![Bildschirmfoto von 2020-04-18 03-59-21](https://user-images.githubusercontent.com/97746/79625357-0a058e80-8129-11ea-9b36-216c8a1fc3bd.png)

**Additional context**

Looking at the [Want to develop on Lektor?](https://github.com/lektor/lektor/blob/5672b976319b9ea2875a9c586466422deeeeab99/README.md#want-to-develop-on-lektor) section of the Lektor `README.md`, I assume we have to run
```bash
make build-js
```
which in turn [would run](https://github.com/lektor/lektor/blob/5672b976319b9ea2875a9c586466422deeeeab99/Makefile#L5)
```bash
npm run webpack
```
... But I don't know how to make `npm` available within `buildPythonPackage`.

**Notify maintainers**
- [No GitHub information about `vozz` in maintainer list.](https://github.com/NixOS/nixpkgs/blob/6b9c0adc240549574b7686a7e3d8e8005976e2a1/maintainers/maintainer-list.nix#L8096-L8099)
- @costrouc

/cc @FRidh who committed vozz' contributions in 85c6ab9c8ad3a26444d73efe16970db6c89611c0

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.115, NixOS, 19.09.2407.b67bc34d4e3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2407.b67bc34d4e3, nixos-unstable-20.09pre218613.ae6bdcc5358"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - python27Packages.lektor
  - python37Packages.lektor
  - python38Packages.lektor
  - lektor  # after nixos/NixPkgs#85475
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85476
