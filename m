From: "pacjo" <pacjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slskd: Fails to start when shares.directories and directories.downloads overlap
Date: Fri, 18 Dec 2026 13:32:14 +0000
Message-ID: <604215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604215
X-GitHub-Login: pacjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Hi, I noticed that slskd fails to start when I define the same path in both shared directories and target download dir like this:

```
  services.slskd = {
    ...

    settings = {
      shares.directories = [ audioMediaDir ];
      directories.downloads = audioMediaDir;
    };
  };
```

with some help I traced it to:
```
❯ systemctl cat slskd | grep -i paths
ReadOnlyPaths=/mnt/media/audio
ReadWritePaths=/mnt/media/audio

❯
```

Issue goes away if I use different paths for both settings options.

### Steps to reproduce

1. enable `services.slskd`
2. set `shares.directories` and `directories.downloads` to point to the same directory
3. see that system rebuilds fine, but slskd no longer starts

### Minimal reproducer

```nix

```

### Expected behaviour

1. Setting the same path in both options wouldn't make the directory unwritable

### Screenshots

_No response_

### Relevant log output

```console
...
gru 18 14:16:23 kronos slskd[1191459]: Invalid configuration:
gru 18 14:16:23 kronos slskd[1191459]:   Directories:
gru 18 14:16:23 kronos slskd[1191459]:     The Downloads field specifies a directory '/mnt/media/audio' that exists, but is not writeable.
...
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 27.05 (Axolotl), 27.05.20261213.39b5f66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos, nixos-hardware, plasma-manager"`
 - nixpkgs: `/nix/store/vgmdc5mrvn9byp027m0pyj4rixgciw5r-source`

### Notify maintainers

@ppom0 @melvyn2 @getchoo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/604215
