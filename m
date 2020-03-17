From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-users-groups.pl: use atomic write_file
Date: Tue, 17 Mar 2020 17:59:08 +0000
Message-ID: <82755.c600215337@nixpkgs.nixlore.dev>
In-Reply-To: <82755@nixpkgs.nixlore.dev>
References: <82755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82755#issuecomment-600215337
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it possible to control location where $tmp file is created for atomic write_file? I think this is fine as long as we have both `$path` and `$tmp` on same filesystem.
> 

yes I do think this is possible: https://metacpan.org/pod/File::Temp#tempfile

> If not, then better to introduce some random cruft into `$path.tmp` name, like, `$path.$random.tmp` and not use `atomic` (because we do atomic rename anyway as a final step).
> 


> I also wonder how to reproduce the race condition. Should I run concurrent `nixos-rebuild test` with two different user configurations?

Honestly, neither do I. I don't know Perl much, therefore maybe I am misjudging the situation. But looking at the script it seems to be in a very bad shape overall. Tons of FIXME's and [an empty salt for generated password hashes](https://github.com/NixOS/nixpkgs/blob/780ee0d2d504a8ba9033826ae709ca618c120a50/nixos/modules/config/update-users-groups.pl#L26) and quite a few spooky bugs which lead to corrupted systems:

* https://github.com/NixOS/nixpkgs/issues/26788
* https://github.com/NixOS/nixpkgs/issues/61755
* https://github.com/NixOS/nixpkgs/issues/69365
* https://github.com/NixOS/nixpkgs/issues/80426

.. Maybe #48378 wasn't such a bad idea after all.
