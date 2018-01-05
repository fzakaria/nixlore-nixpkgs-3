From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeconnect: Mounting phone's filesystem relies on `sshfs`
Date: Fri, 05 Jan 2018 15:02:57 +0000
Message-ID: <33442.c355575554@nixpkgs.nixlore.dev>
In-Reply-To: <33442@nixpkgs.nixlore.dev>
References: <33442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33442#issuecomment-355575554
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My argument in #27806:

> `kdeconnect` can indeed use `sshfs` but I don't think we should make this a required dependency as its not essential for its operation, its just for a certain feature. By installing the program yourself, it ends up on your path and it will function. Yet at the same time, its a tiny package that is added.

This is still *my* opinion.

> This isn't a dependency of kde-connect so attempts to use this feature will mysteriously (to the end-user) fail.

Is there no notification *at all* that it fails to call `sshfs`? If that's the case, then we should either improve that message or simply add `sshfs`.

The implementation would be as in the referred PR a wrapped executable.
