From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc can fail to find header files (and libraries?) when building packages
Date: Thu, 04 Jun 2020 12:07:11 +0000
Message-ID: <8676.c638806756@nixpkgs.nixlore.dev>
In-Reply-To: <8676@nixpkgs.nixlore.dev>
References: <8676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8676#issuecomment-638806756
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it's still worth fixing this...

Based on @peti's comment on #17132 it seems that there are people with setups where `/nix` is a symlink.

It seems to me that if `/nix/store` can be a symlink to something else then it might not be a good idea to convert the path using anything that actually follows symlinks, because paths in the Nix store will actually resolve to something whose path doesn't start with `/nix/store`, so there would be no easy way to actually determine if they belong to the Nix store or not.

@peti How about using `realpath -m -q -s` instead of just `realpath -q`?

This means that symlinks and directories would not actually be followed, as far as I understand it would just be normalizing the path based only on its text, e.g. converting `///tmp/////non_existing_dir///../file` to `/tmp/file`.

There is still an issue where the normalized path according to `realpath -m -q -s` can point to something that is not actually the real path that would be accessed. For example, the result of `realpath -m -q -s /tmp/symlink/../file` is `/tmp/file` while the actual path that would be accessed can be something completely different like `/var/somedir/file` (depending on where `symlink` points to), but this wouldn't be any worse than it currently is, and arguably it would be more correct!

I think if we used `realpath -m -q -s` it would solve the issues that I brought up, especially its non-intuitiveness and time-wasting potential. What do you think?
