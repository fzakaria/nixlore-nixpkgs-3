From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement `systemd.services.<name>.createDirs`
Date: Thu, 10 Apr 2014 00:29:27 +0000
Message-ID: <2189.c40031914@nixpkgs.nixlore.dev>
In-Reply-To: <2189@nixpkgs.nixlore.dev>
References: <2189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2189#issuecomment-40031914
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, my suggestion was actually just to make the systemdirs bit a separate service, not all of preStart. But it's not a huge difference.

The biggest problem with putting this into activation scripts is that it slows down boot. If I have a service that doesn't run all the time or doesn't block other services, but it's state directory is on an NFS mount, we'd have to wait for that filesystem to be up and mounted to even start systemd.
