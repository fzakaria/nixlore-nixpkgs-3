From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Tue, 27 Mar 2018 07:19:06 +0000
Message-ID: <36978.c376422703@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-376422703
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last commit adds a `withSelinux` option to systemd to build it with selinux support, `false` by default so this should not trigger a rebuild. Now  nixos boots with selinux enabled using [this config](https://gist.github.com/xeji/78d4abbb493fc5a5b6f069b41ebdafbe).
For a fully functional selinux-enabled system we might also have to rebuild other packages like `coreutils` and `util-linux`  with selinux support according to the [Arch wiki](https://wiki.archlinux.org/index.php/SELinux).
