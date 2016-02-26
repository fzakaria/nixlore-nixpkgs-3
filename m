From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sw-raid: make mdmon start from initrd
Date: Fri, 26 Feb 2016 12:45:22 +0000
Message-ID: <13447.c189260527@nixpkgs.nixlore.dev>
In-Reply-To: <13447@nixpkgs.nixlore.dev>
References: <13447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13447#issuecomment-189260527
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your patch is about `mdadm-last-resort` -- you probably wanted to mention it, not `-grow-continue`. Notice that I don't think `mdadm-last-resort` would work -- if I understand correctly array won't activate when degraded until this command is run, but we would still be in initrd when that happens so a systemd service won't do much. On the other hand, `mdadm-grow-continue` should work if we just add a service (but please notice that I have no good knowledge of how this works and judge only by documentation, commit messages and service descriptions!).
