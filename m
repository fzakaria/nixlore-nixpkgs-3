From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Sat, 20 May 2017 22:37:29 +0000
Message-ID: <5829.c302903102@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-302903102
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm installing NixOS on a new machine today. Lessons learned:

- Always boot from the livecd with the "nomodeset" option.
- Add `boot.kernelParams = [ "nomodeset" ];` to the config.

That isn't a solution on my other computer, but it seems to fix the same problem on the new one.
