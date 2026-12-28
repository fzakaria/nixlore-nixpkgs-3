From: "vietNGit" <vietNGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qemu_full-11.1.2: Build failure when building samba-4.25.4 for qemu
Date: Mon, 28 Dec 2026 06:37:33 +0000
Message-ID: <608367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608367
X-GitHub-Login: vietNGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228063733.Jh-FaFMw7ZkSilMkflUEanL8MP6lmmb5jWDA-8jUN0k@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

darwin-rebuild fails when building with qemu pkg included

### Steps to reproduce

Add qemu_full as a pkg in `environment.systemPackages`. Run `darwin-rebuild switch` and observe that it fails with error: 
```
error: Cannot build '/nix/store/m7bdz3mafqidik86i2fcwv01kpjpvk6a-samba-4.25.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7bw0ijfyl4vb7n5wrndi7cqjj9a86k9j-samba-4.25.4-dev
         /nix/store/cwvndh9q5rs5wnf4969s0zgkyafwlfip-samba-4.25.4-man
         /nix/store/rk1ifh54wi0g4j6pahk5ag8irl9zmib3-samba-4.25.4
       Last 25 log lines:
       > ../../source3/lib/sysquotas_nfs.c:278:4: warning: passing arguments to a function without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
       >   278 |                         auth_destroy(clnt->cl_auth);
       >       |                         ^
       > /nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/rpc/auth.h:183:35: note: expanded from macro 'auth_destroy'
       >   183 |                 ((*((auth)->ah_ops->ah_destroy))(auth))
       >       |                                                 ^
       > 2 warnings generated.
       >
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.10/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.54.1/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.11.0/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.4/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.6.0/lib'
       > ld: warning: directory not found for option '-L/nix/store/52qfc3fpcrsczzil76n27fhkwkgmqw65-tzdata-2026f/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib'
       >
       > Waf: Leaving directory `/nix/var/nix/builds/nix-95039-4181277799/samba-4.25.4/bin/default'
       > Build failed
       >  -> task in 'sysquotas' failed with exit status 1 (run with -v to display more information)
       For full logs, run:
         nix log /nix/store/m7bdz3mafqidik86i2fcwv01kpjpvk6a-samba-4.25.4.drv
error: Cannot build '/nix/store/v18xy49k56a57dmzr3cgsaw2jhgc7i65-qemu-11.1.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/q0kfpn37brm3gpcsmfvhj5gssn5qr7m5-qemu-11.1.2-doc
         /nix/store/qv66bzk3s2n0s1kasiwg2wivbv8s7a59-qemu-11.1.2
error: Cannot build '/nix/store/dpjqhz9cpkpiyf65cs7h238mz19nxpsm-system-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9dwk1jb7iwgfa5znkc49an93yqr80ki6-system-applications
error: Cannot build '/nix/store/p58crx0bp332vzb6d79ixi9fnh584rnx-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wz4443dlysw02f262bby1inwrhjzwwsk-system-path
error: Cannot build '/nix/store/z7agq1pl7q155i6hcjqvclaikz9hiih0-darwin-system-27.05.2f904fc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sqds39bh452sgaja9hnalybhq7ppdx5c-darwin-system-27.05.2f904fc
```

### Expected behaviour

`darwin-rebuild switch` should run with no error reported for pkg `qemu_full`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I included the build failure full log as a file here since its exceeding the character limit for `Relevent log output` text box. Sorry for the inconvenience 

[samba_fail_log.txt](https://github.com/user-attachments/files/36912644/samba_fail_log.txt)

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.3.0, macOS 27.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/pha443h90acp9ffp9qcgy62rn7irffjr-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@alyssais

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608367
