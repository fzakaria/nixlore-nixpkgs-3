From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosh/tmux/screen broken in NixOS 18.04
Date: Sat, 03 Mar 2018 16:26:29 +0000
Message-ID: <36247.c370160276@nixpkgs.nixlore.dev>
In-Reply-To: <36247@nixpkgs.nixlore.dev>
References: <36247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36247#issuecomment-370160276
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To troubleshoot further, as the user *guest* run: `mosh-server`. You should see an output similar to:
```
MOSH CONNECT 60004 4NeCCgvZFe2RnPgrcU1PQw

mosh-server (mosh 1.3.2)
Copyright 2012 Keith Winstein <mosh-devel@mit.edu>
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>.
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

[mosh-server detached, pid = 30261]
```
Using the above as an example, then run `MOSH_KEY=4NeCCgvZFe2RnPgrcU1PQw mosh-client localhost 60004`. Essentially, you'd be by-passing the SSH-based setup procedure.
