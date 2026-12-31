From: "KirilMihaylov" <KirilMihaylov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: irori-unwrapped
Date: Thu, 31 Dec 2026 20:47:27 +0000
Message-ID: <609950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609950
X-GitHub-Login: KirilMihaylov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

0a961f2ba865a8881a7689536f72d7a37a9b0c9b

### Introduction

Building **irori-unwrapped** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

---

From initial investigations, the differences are mainly in the end value of a name, e.g.: `anon.8b748571ef956c441eaad2af8a86513a.24.llvm.14027339818223552967` where `14027339818223552967` is changed.

The build log itself doesn't indicate anything weird or out of place.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A irori-unwrapped && nix-build '<nixpkgs>' -A irori-unwrapped --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#irori-unwrapped && nix build nixpkgs#irori-unwrapped --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive /nix/store/4ch5wcahza6ky5mkzhz2jwpln8c8yxwx-irori-unwrapped-1.6.8 /nix/store/4ch5wcahza6ky5mkzhz2jwpln8c8yxwx-irori-unwrapped-1.6.8.check
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A irori-unwrapped)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#irori-unwrapped)
```
### Diffoscope log
```console
The log is ~103MiB and I cannot unload files in this field and it is too big to even be published as a Gist.
I have published it in parts here:
    https://github.com/KirilMihaylov/nixpkgs-irori-unwrapped-diffoscope
As the file is too big itself for regular Git repositories on GitHub, I have split it into files.
To recombine the log, run:
    cat diffoscope.*.log >diffoscope.log
```
### Notify maintainers

@iedame @keenanweaver

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/609950
