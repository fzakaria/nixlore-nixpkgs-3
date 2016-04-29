From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: strip binaries in /share
Date: Fri, 29 Apr 2016 13:22:45 +0000
Message-ID: <14824.c215709508@nixpkgs.nixlore.dev>
In-Reply-To: <14824@nixpkgs.nixlore.dev>
References: <14824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14824#issuecomment-215709508
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington I do not think it has to be that way. For example archlinux has in /usr/lib/go/ the same tree as we have in /nix/store/2zrmd44q1cy7vzbsb2n04lx15kkkld57-go-1.5.3/share/go/.
Their PKGBUILD exports GOROOT_FINAL=/usr/lib/go and GOROOT_BOOTSTRAP=/usr/lib/go[1] and moves some output dirs around after install. Debian also has most go files in /usr/lib/go/[2], but at the cost of an extensive golang-go.install[3].

I would not say that every distro has it that way. But it seems like the fix requires non-trivial modifications.

[1] https://projects.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/go#n32
[2] https://packages.debian.org/fr/sid/amd64/golang-go/filelist
[3] http://http.debian.net/debian/pool/main/g/golang/golang_1.6.1-2.debian.tar.xz
