From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use upstream tmpfiles.d
Date: Fri, 04 Oct 2019 19:03:37 +0000
Message-ID: <40594.c538522990@nixpkgs.nixlore.dev>
In-Reply-To: <40594@nixpkgs.nixlore.dev>
References: <40594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40594#issuecomment-538522990
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree this should be done in `systemd.packages` - we recently (#65376) moved support for generators into `systemd.packages` too.

We might also want to add `example/tmpfiles.d` to the list of paths (#69295), or move the systemd tmpfiles to an appropriate location during install.

possible usages: https://github.com/NixOS/nixpkgs/pull/66856
