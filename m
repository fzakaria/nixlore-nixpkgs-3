From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift continuously fails
Date: Thu, 02 Mar 2017 08:03:05 +0000
Message-ID: <23363.c283583650@nixpkgs.nixlore.dev>
In-Reply-To: <23363@nixpkgs.nixlore.dev>
References: <23363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23363#issuecomment-283583650
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because redshift is ```wantedBy = [ "default.target" ];``` which means it's being spawned for the ```sddm``` user as well causing this problem.

The proper way to deal with this is to have sddm launch the various graphical environments using systemd targets that then pull in redshift.

You can work around it like this: ```wantedBy = lib.mkForce [ "graphical-session.target" ];``` but you then need another target to manually activate that pulls this in.

Bottom-line: it will stay broken for a while until proper targets are in place for graphical environments.

It's on my list to fix.
