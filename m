From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: automatically create the .snapshots subvolume with correct permissions
Date: Thu, 13 Apr 2023 13:40:48 +0000
Message-ID: <78046.c1506984215@nixpkgs.nixlore.dev>
In-Reply-To: <78046@nixpkgs.nixlore.dev>
References: <78046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78046#issuecomment-1506984215
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Freed-Wu found this issue trying to debug that error. In my case it was due to having a swapfile on the same subvolume:

- https://github.com/openSUSE/snapper/issues/483#issuecomment-500217107
- http://snapper.io/troubleshooting.html

Fixed with instructions here: https://askubuntu.com/a/1206161

Afterwards snapper can make snapshots again.
