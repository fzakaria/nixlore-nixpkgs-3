From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Terraria server service
Date: Tue, 12 Jul 2016 14:26:53 +0000
Message-ID: <16832.c232064258@nixpkgs.nixlore.dev>
In-Reply-To: <16832@nixpkgs.nixlore.dev>
References: <16832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16832#issuecomment-232064258
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda No the server doesn't save on shutdown unfortunately, so it's possible to lose some state if you shut it down shortly after map changes. It ought to be possible to inject "exit[Enter]" into the session, but that seemed worryingly unreliable (particularly if we later allow users to connect to the server and leave it with a half-typed command for example). I'm not sure it's a good idea unless there's a fallback that kills the process if the "exit" injection fails. What do you think?

The group is leftover from trying to create a tmux socket to connect to the server prompt (user and terraria service both need RW access on the file), but I couldn't get it to work. It drove me nuts that I couldn't get that working so I'll try again and otherwise remove the group :P.

On July 12, 2016 3:30:35 AM PDT, Alexander Ried notifications@github.com wrote:

> Does the server save the world state upon killing the tmux session
> (`systemctl stop terraria`)?
> Also the group looks unused to me, I'd either remove it or at least add
> the user to it.
> 
> ---
> 
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/16832#issuecomment-232001082
