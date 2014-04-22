From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: changed $SHELL to /bin/sh
Date: Tue, 22 Apr 2014 11:59:15 +0000
Message-ID: <2312.c41031133@nixpkgs.nixlore.dev>
In-Reply-To: <2312@nixpkgs.nixlore.dev>
References: <2312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2312#issuecomment-41031133
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what the `if [ -x "@shell@" ]` if for. So it's only executed by the parent, which sets $SHELL for the child.
