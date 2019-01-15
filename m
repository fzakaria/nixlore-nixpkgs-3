From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: user fcron tasks do not have PATH set correctly
Date: Tue, 15 Jan 2019 14:42:51 +0000
Message-ID: <53931.c454415504@nixpkgs.nixlore.dev>
In-Reply-To: <53931@nixpkgs.nixlore.dev>
References: <53931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53931#issuecomment-454415504
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed two things to get fcron scripts to work in NixOS.

1. Avoid using `#!/usr/bin/env bash` at the top of the scripts as bash is not yet in PATH.
2.  source `/etc/profile` before any commands are run.
