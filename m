From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Corruption of files used during init(rd) prevents boot
Date: Wed, 29 May 2024 15:27:20 +0000
Message-ID: <61755.c2137693099@nixpkgs.nixlore.dev>
In-Reply-To: <61755@nixpkgs.nixlore.dev>
References: <61755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61755#issuecomment-2137693099
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate your work on clarifying this! I observed:

- the null bytes in /etc/passwd
- reported size 0 of the files in /var/lib/nixos
- failure to boot
- I consider it likely that the btrfs partition was temporarily full, but when I was called to diagnose the problem several hundred MiB were free (and I did not encounter errors typical of a full btrfs system)

I do not know whether update-users-groups.pl failed. After removing the files in /var/lib/nixos and restarting, the system was back to normal.
