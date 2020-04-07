From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PyGTK deprecation tracking issue
Date: Tue, 07 Apr 2020 12:25:39 +0000
Message-ID: <75478.c610356144@nixpkgs.nixlore.dev>
In-Reply-To: <75478@nixpkgs.nixlore.dev>
References: <75478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75478#issuecomment-610356144
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small note for GNUradio: Upstream released a while ago an update (we haven't packaged yet) that introduces incompatible API changes but it dropped the dependency in PyGTK and Qt4 (related: https://github.com/NixOS/nixpkgs/issues/33248). More details are covered at #82263 . Upstream still maintains a branch for users of the previous version.

I've been working (https://github.com/NixOS/nixpkgs/pull/84401) on making the build of our current version GNURadio more configurable and it should be possible to build the maintainence version without GUI support and hence without needing PyGTK (without needing python2 as well BTW) and still maintaining the reverse dependencies working.
