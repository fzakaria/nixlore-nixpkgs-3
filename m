From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coreboot-rom: init, coreboot-toolchain 26.09 -> 26.12, coreboot-utils use the same source
Date: Fri, 01 Jan 2027 23:19:50 +0000
Message-ID: <610183.c8293417717@nixpkgs.nixlore.dev>
In-Reply-To: <610183@nixpkgs.nixlore.dev>
References: <610183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610183#issuecomment-8293417717
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very glad to see this, and see it as an extension of existing builders like buildUBoot and buildBarebox.

A few things that would be hard to change if/when this is merged:

- $out should be a directory, so we can include things like .config and fmap files.

- `coreboot-rom` attrset doesn't seem like it should be public. Perhaps `buildCoreboot` function in pkgs/misc/coreboot/default.nix (like buildUBoot and buildBarebox) is smaller and easier to evolve.
 
- Committing to all 3 of config/fullConfig/structuredConfig is hard to walk back once people use it. Perhaps we can start with configFile, which doesn't need a renderer. We can add more later if needed.

For context, a few use cases I have working locally that I intend to use this with:

- Alternative payloads (EDK2, CrabEFI)
- Real hardware needing 3rdparty blobs, where I use a `files` attribute.
- Hooks to support things like more flexible fmap builds such as vboot.

cc @elliotbarner who is working on UEFI capsules: https://github.com/NixOS/nixpkgs/pull/589753 and so also might be interested in this.
