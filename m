From: "Multimodcrafter" <Multimodcrafter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghidra-extensions.kaiju: z3 not found
Date: Mon, 14 Dec 2026 13:42:08 +0000
Message-ID: <602327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602327
X-GitHub-Login: Multimodcrafter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When trying to enable the GhiHornPlugin, the plugin fails with the following error message:

```
WARN  (GhiHornPlugin) Error while loading Z3 libraries: kaiju/os/linux_x86_64/libz3.so does not exist (see GettingStarted.md, 'Building Native Components') ghidra.framework.OSFileNotFoundException: kaiju/os/linux_x86_64/libz3.so does not exist (see GettingStarted.md, 'Building Native Components')
```

The `preBuild` script copies the java bindings of z3 directly, however, the file that is copied is called `libz3java.so` and not simply `libz3.so` as the extension expects.

### Steps to reproduce

- Build the following package expression:
```nix
pkgs.ghidra.withExtensions (p: [p.kaiju]);
```
- Launch Ghidra, and open a file in the code browser
- Go to File > Configure
- Enable CERT Kaiju and click on its 'Configure' link
- Enable the GhiHornPlugin and close the dialogs
- Observe the stated error message when going to Help > View Log in the main Ghidra window
- Observe that the Kaiju menu in the code browser has the GhiHorn entry disabled

### Minimal reproducer

```nix

```

### Expected behaviour

The plugin should find the Z3 library and the GhiHorn menu entry in the Kaiju Menu in the code browser should not be disabled.

### Screenshots

_No response_

### Relevant log output

```console
WARN  (GhiHornPlugin) Error while loading Z3 libraries: kaiju/os/linux_x86_64/libz3.so does not exist (see GettingStarted.md, 'Building Native Components') ghidra.framework.OSFileNotFoundException: kaiju/os/linux_x86_64/libz3.so does not exist (see GettingStarted.md, 'Building Native Components')
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.67, NixOS, 26.11 (Zokor), 26.11.20261208.4d32be5`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.35.6`
- channels(root): `"home-manager-25.05.tar.gz, nixos-24.11"`
- nixpkgs: `/nix/store/9r075ydffg4gvx5w32rl0hvprm56cq20-source`

### Notify maintainers

@hexadecimalDinosaur 
@vringar 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602327
