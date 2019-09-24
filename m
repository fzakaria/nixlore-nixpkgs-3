From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Tue, 24 Sep 2019 15:06:35 +0000
Message-ID: <68327.c534602641@nixpkgs.nixlore.dev>
In-Reply-To: <68327@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#issuecomment-534602641
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the module to use _gunicorn_ instead of _uWSGI_ as an application server. Personally, gunicorn seems easier to use than uWSGI, and it is possible to use systemd sandboxing options. Haven't enabled `DynamicUser` because I don't know how to make it work with the command line `moin` utility.

Changes:
* farmconfig setup is no longer used, multiple wikis are implemented through multiple gunicorn systemd units
* default `forceSSL=true` and `enableACME=true` for nginx vhosts
* generated wrapper script no longer shadows the shipped `moin` script

@danieldk @aanderse PTAL
