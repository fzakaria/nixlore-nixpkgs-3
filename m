From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd: don't install home.conf example
Date: Thu, 16 Apr 2020 11:40:01 +0000
Message-ID: <85368.c614599708@nixpkgs.nixlore.dev>
In-Reply-To: <85368@nixpkgs.nixlore.dev>
References: <85368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85368#issuecomment-614599708
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking nixos modules:
`lighthttpd`: defaults to `/srv/www` in the `document-root` option.
`spacecookie`: defaults to `/srv/gopher` in the `root` option.
`tftpd`: defaults to `/srv/tftp` in the `path` option.
`atftpd`: defaults to `/srv/tftp` in the `root` option.
`gitweb`: defaults to `/srv/git` in the `projectroot` option.
`vdr`: defaults to `/srv/vdr/video` in the `videoDir` option. Also conveniently adds a tmpfiles entry.

IMO this change is fine, but subsequently we should note this in the docs and fix the modules with defaults pointing to `/srv/`.
