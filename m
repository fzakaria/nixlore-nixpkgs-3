From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: init
Date: Wed, 06 Mar 2019 20:44:13 +0000
Message-ID: <55936.c470269059@nixpkgs.nixlore.dev>
In-Reply-To: <55936@nixpkgs.nixlore.dev>
References: <55936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55936#issuecomment-470269059
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Systemd already has that condition internally, I don't see a reason to duplicate that logic in the modules.
> 
> Wait what condition do you mean? How this PR is now, I think it could potentially start mpd/mopidy after snapserver.

Right now `mpd` could be started before or after`snapserver`. There is no direct link between the two in `systemd`s dependency graph. The problematic case is if `mpd` is configured to write to `snapserver` but `snapserver` is not started yet. In this case, the current version of `mpd` starts fine but doesn't connect, a future version might fail to start though, there are no guarantees. Adding `Before = [ mpd ];` to the unit would add a connection between the two services and make sure that `snapserver` is up and running before `mpd` can start.
The same applies to any other potential sources.
