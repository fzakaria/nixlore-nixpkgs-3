From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to configure ZFS event daemon
Date: Tue, 22 Jan 2019 14:46:47 +0000
Message-ID: <54435.c456425394@nixpkgs.nixlore.dev>
In-Reply-To: <54435@nixpkgs.nixlore.dev>
References: <54435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54435#issuecomment-456425394
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That also gives the same error. I think the problem is a level deeper. In `zfs.nix`, the key "zfs/zed.d" is defined with a value of `{source = "${packages.zfsUser}/etc/zfs/zed.d/"}`. I want to override just one file, so using "zfs/zed.d/zed.rc" as key, Nix can't merge that with the already defined key "zfs/zed.d" as it's (probably?) not aware that the string key is a filesystem path that could in theory be split.

I've tried various ways to "reprhase" the line in `zfs.nix`. I thought it might be possible to override or extend the zfs derivation and put my desired config file in the source's `zed.rc` file, but haven't got that to work yet.

Another approach, along the same lines, I tried is to create a derivation that copies all files from `"${packages.zfsUser}/etc/zfs/zed.d/"` and then change the `zed.rc` file. But i'm stabbing in the dark a bit here, i don't have much experience with creating derivations and don't know what the stdenv has to offer for this kind of problem.

Anyhow, thanks for trying to help out!
