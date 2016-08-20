From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5 setup hook sets -fPIC which can break builds
Date: Sat, 20 Aug 2016 18:33:04 +0000
Message-ID: <17862.c241216107@nixpkgs.nixlore.dev>
In-Reply-To: <17862@nixpkgs.nixlore.dev>
References: <17862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17862#issuecomment-241216107
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I found the reason already -- `-reduce-relocations` requires that. Arch has disabled this option and someone [there](https://bugs.archlinux.org/task/45283) suggests that this can break PIE, and thus, reduce security. It remains a question how serious this claim is; also, this feature was not disabled in [Gentoo](https://github.com/gentoo/qt/blob/master/eclass/qt5-build.eclass#L617), [Fedora](http://pkgs.fedoraproject.org/cgit/rpms/qt5-qtbase.git/tree/qt5-qtbase.spec#n392) or Ubuntu/Debian (at least all they don't specify the flag which means that `./configure` tries to figure out its best, which IIUC means that it's enabled for x86).
