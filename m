From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: UX: Should we use a NixOS short version?
Date: Tue, 26 Nov 2019 16:10:42 +0000
Message-ID: <74276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74276
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The NixOS version number is very long.

```
$ nixos-version 
19.09.1320.4ad6f1404a8 (Loris)
```

It's good to know from which nixpkgs commit it was built. Needed for issues here.

But a user don't have to know the exact version. One rather uses the release version like used in the [release-notes](https://nixos.org/nixos/manual/release-notes.html#sec-release-19.09) when talking about it.

The long version also leads to UI breaking. For example in the Pantheon settings about panel:

![Screenshot from 2019-11-26 16-45-04](https://user-images.githubusercontent.com/91113/69648728-1f8bf600-106c-11ea-91b3-021bad6b2d97.png)

That looks broken. I would like to have just "NixOS 19.09 (Loris)" there.

## Possible solution

I propose to use the **release version** in end-user facing places and the **full version** which includes the revision for developers and debug tools.

That would mean:

nixos version = "19.09"
nixos full version = "19.09.1320.4ad6f1404a8"

Use nixos version in:

- /etc/os-release
- lsb-release script

Use full nixos version in:

- nixos-version
- nix-info

What do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74276
