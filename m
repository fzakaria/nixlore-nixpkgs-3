From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: 2019-10-05 -> 2020-03-21
Date: Thu, 09 Apr 2020 15:55:22 +0000
Message-ID: <83193.c611605487@nixpkgs.nixlore.dev>
In-Reply-To: <83193@nixpkgs.nixlore.dev>
References: <83193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83193#issuecomment-611605487
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @JoshuaFern you probably have inpurities from your environment. Are you running KDE or some other DE, by any chance?

Just i3wm

> Try running the program within `nix-shell --pure`.

Sure, still seems to run fine.
```
nixos-workstation% nix-shell --pure -p citra -I nixpkgs=https://github.com/JoshuaFern/nixpkgs/archive/83616f1bc50b9727b5c7d0ff60e063dbdd5d5a92.tar.gz
unpacking 'https://github.com/JoshuaFern/nixpkgs/archive/83616f1bc50b9727b5c7d0ff60e063dbdd5d5a92.tar.gz'...
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/m8czkhz4abcz367scm8a429agyyp1f06-bash-interactive-4.4-p23-dev
copying path '/nix/store/m8czkhz4abcz367scm8a429agyyp1f06-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

[nix-shell:~/git/nixpkgs]$ citra-qt
QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/run/user/1000/runtime-jdf'
```

Let me know if I ran it correctly.
