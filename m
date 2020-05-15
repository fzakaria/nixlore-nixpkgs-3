From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/buildbot: enable configurable rotation of twistd.log files
Date: Fri, 15 May 2020 18:53:06 +0000
Message-ID: <87861.c629422673@nixpkgs.nixlore.dev>
In-Reply-To: <87861@nixpkgs.nixlore.dev>
References: <87861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87861#issuecomment-629422673
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Buildbot should be [configured to not produce `twistd.log` files](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/continuous-integration/buildbot/master.nix#L261), instead logging to stdout (which goes to the journal), so I'm not sure why your instance is producing these log files.

My instance's state directory only contains `http.log` files, whose rotation can be controlled by options in the buildbot config file.
