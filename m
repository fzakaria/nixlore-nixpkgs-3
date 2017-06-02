From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcache udev rules not installed outside initrd
Date: Fri, 02 Jun 2017 18:55:02 +0000
Message-ID: <26281.c305880467@nixpkgs.nixlore.dev>
In-Reply-To: <26281@nixpkgs.nixlore.dev>
References: <26281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26281#issuecomment-305880467
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wild guess as to what your problem might be: did you by chance test this with a newly-created bcache volume, without putting a filesystem on it? The UUID and label in the symlink belong to the filesystem, not to the volume itself.
