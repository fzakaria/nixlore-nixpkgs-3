From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Newer version of pango seems to have broken a few packages
Date: Wed, 18 Dec 2019 22:00:34 +0000
Message-ID: <75790.c567231741@nixpkgs.nixlore.dev>
In-Reply-To: <75790@nixpkgs.nixlore.dev>
References: <75790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75790#issuecomment-567231741
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gtkglext` no longer depends on `pangox-compat` on its master branch:

* https://gitlab.gnome.org/Archive/gtkglext/commit/df7a7b35b80b395d7ba411c7f727970a46fb0588

We should probably switch to that.

`pangox-compat` should not be needed in `anydesk` according to the README in https://download.anydesk.com/linux/anydesk-5.5.1-amd64.tar.gz, I suspect it was only there because we did not propagate it until https://github.com/NixOS/nixpkgs/commit/2b989f9d73187c0db9fefea0e2d70b9cb61409f4

ebassi also suggests switching to HEAD and says we need not worry about ABI changes:

> Those functions were private symbols; you had to use a #define to enable them and there were no stability guarantees
