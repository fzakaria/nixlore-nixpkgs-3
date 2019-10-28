From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 6.2.2 -> 6.2.3
Date: Mon, 28 Oct 2019 11:26:51 +0000
Message-ID: <71512.c546904334@nixpkgs.nixlore.dev>
In-Reply-To: <71512@nixpkgs.nixlore.dev>
References: <71512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71512#issuecomment-546904334
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, the checksum has indeed changed. But only on the file hosted on https://dbeaver.io/files/6.2.3/ (the asset of the GitHub Release https://github.com/dbeaver/dbeaver/releases/tag/6.2.3 still matches the expected checksum).

```
~ nix-prefetch-url https://dbeaver.io/files/6.2.3/dbeaver-ce-6.2.3-linux.gtk.x86_64.tar.gz
[52.9 MiB DL]
path is '/nix/store/5fpygq6z6nlwn16icsdir50acbp2nx3d-dbeaver-ce-6.2.3-linux.gtk.x86_64.tar.gz'
0kkfk7j5dqmwzal64qhk8m2qf6cw6xqgqx1s8v2kx0500lw9d39l
~ nix-prefetch-url https://github.com/dbeaver/dbeaver/releases/download/6.2.3/dbeaver-ce-6.2.3-linux.gtk.x86_64.tar.gz
[52.9 MiB DL]
path is '/nix/store/rx6ibc9kai15mmmsv34djgrshgwpk518-dbeaver-ce-6.2.3-linux.gtk.x86_64.tar.gz'
1v4sllzvaz4fj8s14ddzw11wczlghbdppv8fl5jg6xglg687sgaj
```

When checking the expected checksum from https://dbeaver.io/files/6.2.3/checksum/ the "new" checksum seems to be the "correct" one ...
```
~ sha256sum *dbeaver*.tar.gz
348d963805a0803ec5463a74fc70379c19874545136262a8fabce256e4996e4e  dbeaver_io_dbeaver-ce-6.2.3-linux.gtk.x86_64.tar.gz
523d7d9079f475f364a10eed7bdb828f7ec643e0bf351234928e7cb53fa59aec  github_dbeaver-ce-6.2.3-linux.gtk.x86_64.tar.gz
~ cat dbeaver-ce-6.2.3-linux.gtk.x86_64.tar.gz.sha256
348d963805a0803ec5463a74fc70379c19874545136262a8fabce256e4996e4e
```

When comparing the contents of the two archives some of the bundled dependencies have been updated/changed.
