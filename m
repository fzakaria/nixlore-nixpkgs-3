From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS kernels taint themselves with E at boot because module certificates are not embedded in the image
Date: Sun, 20 Dec 2026 15:47:36 +0000
Message-ID: <605100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605100
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Since #571181, Nixpkgs kernels are built with `CONFIG_MODULE_SIG=y` and `kmodigest` signs every module. The certificates for those signatures are collected in `modules.cer`, but the kernel image that NixOS boots does not contain them. As a result, module verification fails at boot and the kernel sets the E (`UNSIGNED_MODULE`) taint flag:

```
autofs4: module verification failed: signature and/or required key missing - tainting kernel
```

This happens with the default kernel and no external modules.

### Steps to reproduce

1. Save this as `default-kernel-taint.nix`:
    ```nix
    let
      nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/1a164748c5d5451df848db85587cb879247d700a.tar.gz";
      pkgs = import nixpkgs { system = "x86_64-linux"; };
    in
    pkgs.testers.runNixOSTest {
      name = "default-kernel-taint";
      nodes.machine = { };
      testScript = ''
        machine.wait_for_unit("multi-user.target")
        print(machine.succeed("uname -r"))
        print(machine.succeed("cat /proc/sys/kernel/tainted"))
        print(machine.succeed("journalctl -k --no-pager --grep='X.509|module verification'"))
      '';
    }
    ```
2. Run `nix build -L --no-link -f ./default-kernel-taint.nix` on `x86_64-linux`.
3. The log shows the verification failure and a taint value of 8192, which is the E flag alone[^1].

[^1]: https://docs.kernel.org/admin-guide/tainted-kernels.html

### Expected behaviour

The system boots without tainting the kernel, since all of its modules come from Nixpkgs and are signed.

### Screenshots

_No response_

### Relevant log output

```console
vm-test-run-default-kernel-taint> [14.03s] machine: must succeed: uname -r
vm-test-run-default-kernel-taint> [14.05s] machine: (finished: must succeed: uname -r, in 0.02 seconds)
vm-test-run-default-kernel-taint> 6.18.68
vm-test-run-default-kernel-taint>
vm-test-run-default-kernel-taint> [14.05s] machine: must succeed: cat /proc/sys/kernel/tainted
vm-test-run-default-kernel-taint> [14.06s] machine: (finished: must succeed: cat /proc/sys/kernel/tainted, in 0.01 seconds)
vm-test-run-default-kernel-taint> 8192
vm-test-run-default-kernel-taint>
vm-test-run-default-kernel-taint> [14.06s] machine: must succeed: journalctl -k --no-pager --grep='X.509|module verification'
vm-test-run-default-kernel-taint> [14.09s] machine: (finished: must succeed: journalctl -k --no-pager --grep='X.509|module verification', in 0.03 seconds)
vm-test-run-default-kernel-taint> Dec 20 14:42:08 machine kernel: Loading compiled-in X.509 certificates
vm-test-run-default-kernel-taint> Dec 20 14:42:08 machine kernel: autofs4: module verification failed: signature and/or required key missing - tainting kernel
vm-test-run-default-kernel-taint> Dec 20 14:42:13 machine kernel: cfg80211: Loading compiled-in X.509 certificates for regulatory database
vm-test-run-default-kernel-taint> Dec 20 14:42:13 machine kernel: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
vm-test-run-default-kernel-taint> Dec 20 14:42:13 machine kernel: Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9-xanmod1, NixOS, 26.11 (Zokor), 26.11.20261215.1a16474`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.0`
 - nixpkgs: `/nix/store/j9p97dhqb1vfi1n8yw8d8pkwh798dfh1-nixpkgs`

### Notify maintainers

@NixOS/boot-security

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/605100
