From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-users-groups.pl: use atomic write_file
Date: Tue, 17 Mar 2020 16:40:08 +0000
Message-ID: <82755.c600174071@nixpkgs.nixlore.dev>
In-Reply-To: <82755@nixpkgs.nixlore.dev>
References: <82755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82755#issuecomment-600174071
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is it possible to control location where $tmp file is created for atomic write_file? I think this is fine as long as we have both `$path` and `$tmp` on same filesystem.

If not, then better to introduce some random cruft into `$path.tmp` name, like, `$path.$random.tmp` and not use `atomic` (because we do atomic rename anyway as a final step).

I also wonder how to reproduce the race condition. Should I run concurrent `nixos-rebuild test` with two different user configurations?
