From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub: Add `boot.loader.grub.extraGrubInstallArgs` option
Date: Thu, 23 Apr 2020 22:45:35 +0000
Message-ID: <85895.c618709535@nixpkgs.nixlore.dev>
In-Reply-To: <85895@nixpkgs.nixlore.dev>
References: <85895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85895#issuecomment-618709535
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note: I think the line-based `/boot/grub/state` format in that perl script is suboptimal, as it has no real backwards compatibility, and cannot cleanly encode arbitrary data types (e.g. I had to use JSON to encode a list of strings). The `devices` list is encoded as comma-separated paths, which works in practice but is not fully technically correct because paths can have commas in them.

I think it would be better to switch the state file fully to a proper serialisation format, like JSON; that would also make the code cleaner and adding more fields easier. But that is for a another PR.
