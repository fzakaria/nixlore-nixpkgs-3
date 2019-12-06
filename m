From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lost git over ssh access to GitLab after update
Date: Fri, 06 Dec 2019 09:02:37 +0000
Message-ID: <74978.c562491041@nixpkgs.nixlore.dev>
In-Reply-To: <74978@nixpkgs.nixlore.dev>
References: <74978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74978#issuecomment-562491041
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl why that PR specifically? f3eb063ecfb0cb76e2cef1e9c9764cdee92f9ed7 and a33ddd7a68d222d1096d390df39068651cc13c79 patched `gitlab-shell` to write `/run/current-system/sw/bin/gitlab-shell` instead of just the hardcoded path to `/var/gitlab/state/home/.ssh/authorized_keys` (which was a bug previously) - but there's no code fixing up manually in that file (because it's hard to get right, and probably not a good idea too).

It's re-adding those keys via the web interface, or manually fixing in the file.

We might want to document this in the 19.09 release notes, though.
