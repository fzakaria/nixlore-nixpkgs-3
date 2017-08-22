From: "locdtm" <locdtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: automatically use user namespaces on supporting systems
Date: Tue, 22 Aug 2017 11:37:28 +0000
Message-ID: <28425.c324000207@nixpkgs.nixlore.dev>
In-Reply-To: <28425@nixpkgs.nixlore.dev>
References: <28425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28425#issuecomment-324000207
X-GitHub-Login: locdtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, not at all :) Right now, I don't have (access to) a system that is set up correctly to test this.

I also don't know whether separate UIDs and/or separate GIDs for processes and/or files [break anyone's workflow](https://xkcd.com/1172). Comments welcome! Maybe this isn't such a great idea after all.

Also, we'd get this change for free if `containers.nix` were rewritten to make use of the `systemd-nspawn` template.
