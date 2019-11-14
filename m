From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/eternal-terminal: add firewall information
Date: Thu, 14 Nov 2019 22:41:51 +0000
Message-ID: <71917.r317309705@nixpkgs.nixlore.dev>
In-Reply-To: <71917@nixpkgs.nixlore.dev>
References: <71917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71917#pullrequestreview-317309705
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a recurring question, see #19504
The consensus is that opening port should be a deliberate admin decision and we don't want to do it automatically. Plus you may want to make a service reachable only on some interfaces but not all.
`sshd` is actually the exception here, not the model. :) It's here to avoid users locking themselves out too easily.
And even if a module provides a convenience option for the default NixOS firewall, the default should be false and not true.

Maybe a simpler approach is to just mention the prerequisite in the description of the module `port` option.

BTW adding yourselves to maintainers-list should be a separate commit. :)
