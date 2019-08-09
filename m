From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase the system user id range
Date: Fri, 09 Aug 2019 13:27:12 +0000
Message-ID: <65698.c519918507@nixpkgs.nixlore.dev>
In-Reply-To: <65698@nixpkgs.nixlore.dev>
References: <65698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65698#issuecomment-519918507
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth `StateDirectory` and co. won't chown recursively when the top-most directory already has the correct perms (source: `man systemd.exec`), so this can be used for such cases.

`systemd.tmpfiles` doesn't have such a mechanism unfortunately. It can either chown recursively with `Z` or it doesn't chown at all if that's not used (the `d` directive only does anything if the directory doesn't exist yet) (see `man tmpfiles.d`)
