From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Add user options for ForceCommand and ChrootDirectory
Date: Sun, 28 Jul 2019 00:23:25 +0000
Message-ID: <53024.c515722846@nixpkgs.nixlore.dev>
In-Reply-To: <53024@nixpkgs.nixlore.dev>
References: <53024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53024#issuecomment-515722846
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely up to speed with the RFC, an what it will mean in the end.

Though, I think the RFC would not affect these options, they are augmentations, compared to the behaviour of sshd; the options are configured on the user, rather than having to manually match users in the configuration. AFAIUI RFC 42 is more about reducing the amount of "dumb" 1:1 mappings between options and configuration files.

Though I can see the ground would be to map a `settings`-based approach, something like `users.users.<name?>.openssh.matchBlock` where it maps through such a module to any openssh option for that user.

So yeah, you're right, let's see how RFC 42 goes I guess.
