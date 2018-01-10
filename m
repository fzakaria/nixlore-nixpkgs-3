From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: taskwarrior shell tab complete doesnt work anymore
Date: Wed, 10 Jan 2018 17:08:28 +0000
Message-ID: <33704.c356669113@nixpkgs.nixlore.dev>
In-Reply-To: <33704@nixpkgs.nixlore.dev>
References: <33704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33704#issuecomment-356669113
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the completion script doesn't depend on bash-completion (which explains the `.sh` suffix), so probably expects to be put in `/etc/bash_completion.d/` or something similar. At the moment there's no real difference (aside from lazy loading) between `share/bash-completion/completions/` and `etc/bash_completion.d/` though.
