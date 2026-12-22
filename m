From: "Serendipia2" <Serendipia2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE: Weird lockscreen refuses to take right password to unlock itself.
Date: Tue, 22 Dec 2026 13:52:40 +0000
Message-ID: <605988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605988
X-GitHub-Login: Serendipia2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

I am a bit of a pissed off with this one. In

https://github.com/user-attachments/assets/75c24f26-8501-4f8f-a7e8-7f55d1f13d1f
https://github.com/user-attachments/assets/72c7af47-1c40-449f-886f-9e7f2ed027d2

NixOS 26.11 stable, KDE locks itself with a particularly strange lockscreen (not the typical starting lockscreen), it says that my user has requested the lock (false) and then when the right password is inputted (yes, I have double checked, I went control+al+f3, and put there and log in successfully with no issues), it just says the password is incorrect and keeps the system lock.

I have been able to reproduce in 2 different systems, with 2 different passwords.

### Steps to reproduce

Have NixOS 26.11 stable with KDE. In my case, updated from 26.05, in case it is relevant.
Open KDE, open firefox.
Leave system unattended for whatever amount of time, I dont know.
Come back and find weird lockscreen requesting password.
Input right password, see how it refuses to unlock itself.

### Minimal reproducer
```nix
nix-build -E 'let nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-26.11.tar.gz"; pkgs = import nixpkgs { config = {}; overlays = []; }; in pkgs.kdePackages.plasma-desktop'
unpacking 'https://github.com/NixOS/nixpkgs/archive/nixos-26.11.tar.gz' into the Git cache...
/nix/store/72rs7dqnwi95rb9an9brhqzjn2npklf0-plasma-desktop-6.8.4
```
### Expected behaviour

I expect that the lockscreen would be KDE lockscreen not the blue with windows I got.
I would also expect that after putting the password, the system would be unlocked.

### Screenshots

https://github.com/user-attachments/assets/b1606e8b-5673-447b-8e5b-0f15e9641948
https://github.com/user-attachments/assets/d5828710-bc52-43ec-9ae0-0e6ef6c314f2

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.70, NixOS, 26.11 (Zokor), 26.11.20261220.1fbe61b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.11"`
 - nixpkgs: `/nix/store/f6m1z1j3pnf9kn1v4xdj7mp9q60zq99p-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/605988
