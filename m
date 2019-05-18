From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: validate ssh configs during build
Date: Sat, 18 May 2019 10:35:10 +0000
Message-ID: <58718.c493666716@nixpkgs.nixlore.dev>
In-Reply-To: <58718@nixpkgs.nixlore.dev>
References: <58718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58718#issuecomment-493666716
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will validation fail if someone utilizes the sshd `Include` command in their `extraConfig`?

What if I'm running `nixops` and specify a `ChrootDirectory` directory that only exist on the target machine?

Does `DenyGroups` get validated and fail if the groups don't exist?

If `sshd -t` doesn't depend on the system environment too heavily this PR is fine, but generally these validation steps implemented this way concern me because they usually don't concretely validate anything but instead simply let you know that your configuration will probably work... sometimes... hopefully... as long as you didn't do anything too exotic.

I don't want to be sounding too negative on this topic, but when a few attempts at implementing validation on the `httpd` service ran into all sorts of problems I was very discouraged.

It's a shame there isn't some sort of stage between the building and activation of a generation that checks like this can run and then abort activation if the checks do not see succeed, leaving the user on the current generation without having cycled any services.
