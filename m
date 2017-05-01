From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] {terminology,ephoto,rage,econnman}: wrap libcurl.so in LD_LIBRARY_PATH
Date: Mon, 01 May 2017 21:49:04 +0000
Message-ID: <25412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25412
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

EFL applications depend on `libcurl.so`. Although `efl` has `curl` on `propagatedBuildInputs`, and these packages have `efl` on `buildInputs`, when the applications are run they give error messages about `libcurl.so` not being found. For instance:
```
$ terminology 
ERR<18518>:ecore_con lib/ecore_con/ecore_con_url_curl.c:288 _c_init() Could not find libcurl.so.5, libcurl.so.4
```
`libcurl.so` is not listed by `ldd`, though:
```
$ ldd $(readlink -f $(which terminology)) | grep -i curl
$
```
Explicitly adding the directory containing `libcurl.so` to `LD_LIBRARY_PATH` fixes this issue.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25412
base-commit: 59c699e9b93818f643b4faa423596aecd60437ee
