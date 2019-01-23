From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Wed, 23 Jan 2019 13:37:44 +0000
Message-ID: <53901.c456803888@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-456803888
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I can see old efi stubs are also not yet removed in remove_old_entries.

NixOS removes all of its own files on each switch, so this is already solved.

> This append-initrd script also looks a bit fishy to me because it appends the same secrets over and over again to existing initrds. Also this only affect the non-secure boot case at the moment.

also a non-issue, since those files are "new" on each run.
