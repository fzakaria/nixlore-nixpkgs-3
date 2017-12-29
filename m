From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glusterfs >= 3.13 will be missing some installed files
Date: Fri, 29 Dec 2017 04:45:21 +0000
Message-ID: <33159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33159
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing gluster 3.13.1 (not yet in nixpkgs) today, I noticed that stuff broke in the middle of execution.

I don't know if that's the reason, but some files for new features are missing from the installation.

There's some new features, and at least the new `./extras/group-metadata-cache` from the gluster source has to be copied to `/var/lib/glusterd/groups/metadata-cache` (it does it via the Makefile on other distros; I'm very disappointed that gluster keeps on _adding_ new stuff being added to `/var` via their Makefile, it's a horrible practice).

This ticket is just a reminder for me to check those issues when upgrading nixpkgs to 3.13 or more likely 3.14.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33159
