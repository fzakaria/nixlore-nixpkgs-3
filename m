From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: build embedded, uwsgi: enable php plugin
Date: Sun, 02 Oct 2016 11:01:21 +0000
Message-ID: <19139.c250965699@nixpkgs.nixlore.dev>
In-Reply-To: <19139@nixpkgs.nixlore.dev>
References: <19139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19139#issuecomment-250965699
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar @ericsagnes I updated the PR with your changes.
Travis fails with `configure: error: Cannot find ldap libraries in /usr/lib`. I think `LDAP_LIBDIR=${openldap.out}/lib` needs to be passed in `preBuild` as seen in `php/default.nix`, but that doesn't work… `php`, `php-embed` and `uwsgi` build fine for me locally.
