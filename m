From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zmap: init at 2.1.1
Date: Fri, 10 May 2019 06:05:50 +0000
Message-ID: <61048.c491167988@nixpkgs.nixlore.dev>
In-Reply-To: <61048@nixpkgs.nixlore.dev>
References: <61048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61048#issuecomment-491167988
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You've addressed all the comments except #61048 (comment) #61048 (comment)

Yeah I've pushed the `meta.platform` fix before I've seen your comment about marking it broken :)

> fixed the issue with byacc not being found for me...

Ahh, I'm afraid I misunderstood the idea behind `--program-transform-name`, sorry!

>And for the config file situation, it depends on how it's intended to be used in NixOS.
For example, it default reading the config from /etc and not the bundled one in the prefix is useful if there is a nixos module which just adds it to environment.systemPackages and uses environment.etc to link the config from within its output.

>  For example, it default reading the config from /etc and not the bundled one in the prefix is useful if there is a nixos module which just adds it to environment.systemPackages and uses environment.etc to link the config from within its output.

:+1:
