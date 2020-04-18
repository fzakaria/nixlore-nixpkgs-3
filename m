From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.03] Linux latest is for the previous release
Date: Sat, 18 Apr 2020 17:54:54 +0000
Message-ID: <85504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85504
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it has been loosely defined by precedent, here is the update policy for the kernels in the stable branches:

 1. All maintained EOL versions are kept and updated.
 1. The latest kernel version is updated to follow the current latest release.

The first point is important for users using a previous or current LTS, and especially important considering the default kernel is always the latest LTS. I don't think there is anything to discuss about this point here.

The second  point is important for a specific use case. Sometimes it happens that a release uses a year old LTS, and this creates issues for some new hardware setups that are often better in the latest releases. This is even more true with the (still unpublished) `new-kernel` variant of the iso, as it allows those users to start the installer, where sometimes the default release won't start.

It is important that the latest release **never downgrades** to a previous version (LTS or not). It could end up being several releases behind, and considered a breaking change. It is also important that the version stays fresh and maintained, so it shouldn't be a version that will be EOL'd, and especially not stay the version that is EOL'd.

* * *

The current (upcoming) release branch (20.03) currently has the following:

```
# pkgs/top-level/all-packages.nix
16712   linuxPackages_latest = linuxPackages_5_5;
```

There is no `linuxPackages_5_6` upgrade as would be expected.

* * *

The current stable branch (19.09) seems to have suffered a similar fate,

```
# pkgs/top-level/all-packages.nix
15776   linux_latest = callPackage ../os-specific/linux/kernel/linux-5.4.nix {
```

I would have expected to see `linux-5.6` here.

* * *

Additionally, for 19.09 we did the following, which I am still ambivalent about:

> The versioned attribute names for non-LTS versions are dropped (to respect [this release step](https://github.com/NixOS/nixpkgs/blob/75f604eb2c7803bdc503e92930afa874505ed5d5/nixos/doc/manual/development/releases.xml#L103-L110).

So let's say 5.6 is the latest, we wouldn't see a `linuxPackages_5_6` attribute, but `linuxPackages_latest` would be 5.6.

Though that's not exactly relevant to kernel update policy, and a release management step.

* * *

For previous discussions, see #70202, #50412

* * *

@NeQuissimus, has there been a change since our previous discussions? Is there an issue I'm not seeing here that prevents updating to the latest kernel release in the stable NixOS releases?

Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85504
