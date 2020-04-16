From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd: don't install home.conf example
Date: Thu, 16 Apr 2020 13:36:50 +0000
Message-ID: <85368.c614657646@nixpkgs.nixlore.dev>
In-Reply-To: <85368@nixpkgs.nixlore.dev>
References: <85368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85368#issuecomment-614657646
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rouven Czerwinski <notifications@github.com> writes:

> Checking nixos modules:
> `lighthttpd`: defaults to `/srv/www` in the `document-root` option.
> `spacecookie`: defaults to `/srv/gopher` in the `root` option.
> `tftpd`: defaults to `/srv/tftp` in the `path` option.
> `atftpd`: defaults to `/srv/tftp` in the `root` option.
> `gitweb`: defaults to `/srv/git` in the `projectroot` option.
> `vdr`: defaults to `/srv/vdr/video` in the `videoDir` option. Also conveniently adds a tmpfiles entry.
>
> IMO this change is fine, but subsequently we should note this in the docs and fix the modules with defaults pointing to `/srv/`.

As far as I can tell none of those modules have been modified since the
/srv rule was introduced.  Which presumably means they worked fine
before /srv was added in January, and will continue to work fine after.
