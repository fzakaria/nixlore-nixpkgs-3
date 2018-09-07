From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't build nixos-unstable: ...user-environment/share/mime/packages' does not exist!
Date: Fri, 07 Sep 2018 11:54:42 +0000
Message-ID: <46162.c419416519@nixpkgs.nixlore.dev>
In-Reply-To: <46162@nixpkgs.nixlore.dev>
References: <46162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46162#issuecomment-419416519
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `/share/mime` probably needs to be a directory instead of a symlink. Not sure how did it work before.

https://github.com/NixOS/nixpkgs/blob/d261df5fc15d41a4745e1f1482fd630d207d3f79/pkgs/build-support/buildenv/builder.pl#L34-L40
