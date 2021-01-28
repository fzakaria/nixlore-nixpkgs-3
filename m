From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loginctl attach fails with "Could not attach device: Read-only file system" message
Date: Thu, 28 Jan 2021 18:42:47 +0000
Message-ID: <86581.c769293583@nixpkgs.nixlore.dev>
In-Reply-To: <86581@nixpkgs.nixlore.dev>
References: <86581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86581#issuecomment-769293583
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this. [Looks like upstream is prepared to take the patch](https://github.com/systemd/systemd/issues/15781#issuecomment-626978829) as a fall back one (i.e., if it was modified to first try /etc/udev/rules.d and fall back to /run/udev/rules.d).
