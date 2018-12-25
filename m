From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: use multiple outputs for GNUInstallDirs
Date: Tue, 25 Dec 2018 22:52:35 +0000
Message-ID: <52859.c449877818@nixpkgs.nixlore.dev>
In-Reply-To: <52859@nixpkgs.nixlore.dev>
References: <52859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52859#issuecomment-449877818
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we change it there?

I guess so, since libexec is for binaries which are likely to depend on libraries, while libraries may not depend on the binaries; but @vcunat has moved libexec from bin to lib in 3ec413ceced044131825c090f29a48768b562797 seemingly intentionally.

> As for the warning, I think it might be useful to retain it.

Why? So far it has been only distracting. With more variables we will turn blind to it.
