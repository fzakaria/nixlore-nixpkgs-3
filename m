From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement `systemd.services.<name>.createDirs`
Date: Mon, 14 Jul 2014 22:08:08 +0000
Message-ID: <2189.c48966624@nixpkgs.nixlore.dev>
In-Reply-To: <2189@nixpkgs.nixlore.dev>
References: <2189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2189#issuecomment-48966624
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whatever is chosen, the scripts that create directories should check and ensure that the uid/gid is still correct upon activation.

In NixOS, during development and in various branches, service uids and gids do change.  Activation scripts that do chmod/chown ensure that services work.  Scripts that assume that uids/gids never change break.
