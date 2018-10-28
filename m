From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS(?) mounts on mountpoints with spaces in the name fail
Date: Sun, 28 Oct 2018 13:09:48 +0000
Message-ID: <49019.c433703957@nixpkgs.nixlore.dev>
In-Reply-To: <49019@nixpkgs.nixlore.dev>
References: <49019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49019#issuecomment-433703957
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have a look at a simple test script such as `nixos/tests/fsck.nix`.
A possible test strategy might be to create two mount points that mount the same file system. The first one is simple (without spaces in the name). Just create an empty file with touch in that path. The second mount point contains spaces. Then check with (1) `systemctl` if the mount unit has been successfully load and (2) if you find the file that you have created earlier under the new mount point.
