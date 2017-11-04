From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing a device specified in a fileSystem entry will crash the system
Date: Sat, 04 Nov 2017 23:19:20 +0000
Message-ID: <20353.c341936983@nixpkgs.nixlore.dev>
In-Reply-To: <20353@nixpkgs.nixlore.dev>
References: <20353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20353#issuecomment-341936983
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered this issue recently after deleting a zfs dataset I didn't need anymore ­— was very confused as to why `nixos-rebuild switch` dropped me to emergency mode, and previous generations wouldn't boot either! Refusing to boot a generation with missing filesystems is reasonable, but we really shouldn't break everything when switching into such a config…
