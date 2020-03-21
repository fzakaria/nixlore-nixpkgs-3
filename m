From: "tytso" <tytso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: e2fsprogs 1.45.2 transient failures
Date: Sat, 21 Mar 2020 01:53:39 +0000
Message-ID: <65471.c601976438@nixpkgs.nixlore.dev>
In-Reply-To: <65471@nixpkgs.nixlore.dev>
References: <65471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65471#issuecomment-601976438
X-GitHub-Login: tytso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The MMP feature requires that the underlying storage device (e.g., the block device, or a file if you are using an image) that supports O_DIRECT.  So for the MMP tests, it requires that /tmp is either tmpfs (for which we have a special case to skip the test) or it must be a file system which supports O_DIRECT.  ext2 and btrfs doesn't support O_DIRECT.
