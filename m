From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: use multiple outputs for GNUInstallDirs
Date: Tue, 25 Dec 2018 22:59:47 +0000
Message-ID: <52859.c449878038@nixpkgs.nixlore.dev>
In-Reply-To: <52859@nixpkgs.nixlore.dev>
References: <52859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52859#issuecomment-449878038
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess so, since libexec is for binaries which are likely to depend on libraries, while libraries may not depend on the binaries

I think udisks is an example of a library that depends on a daemon from `libexec`. libinput is another one that comes to mind, though there it might make sense to split it to yet another output (`service`, or `daemon` like `dbus` has).

> Why? So far it has been only distracting. With more variables we will turn blind to it.

It can serve as a reminder to pester upstream about it.
