From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: validate ssh configs during build
Date: Thu, 23 May 2019 11:56:50 +0000
Message-ID: <58718.c495187335@nixpkgs.nixlore.dev>
In-Reply-To: <58718@nixpkgs.nixlore.dev>
References: <58718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58718#issuecomment-495187335
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will validation fail if someone utilizes the sshd Include command in their extraConfig?

Unless I'm missing something, this won't break validation (tested with `sshd` from `OpenSSH_7.9p1` on NixOS 19.03).

> Does DenyGroups get validated and fail if the groups don't exist?

Same here. It seems as no content is validated, however syntax and the specified options.

> I don't want to be sounding too negative on this topic, but when a few attempts at implementing validation on the httpd service ran into all sorts of problems I was very discouraged.

IIRC this is also implemented for prometheus and I actually liked it while using that module.
Can you please send me a link to the discussion? I'd be very interested in learning which problems were faced there :) 

> It's a shame there isn't some sort of stage between the building and activation of a generation that checks like this can run and then abort activation if the checks do not see succeed, leaving the user on the current generation without having cycled any services.

That's actually an interesting idea for the "Future work" section of RFC#42 which actually recommends the use of config validation tools if available/possible.
