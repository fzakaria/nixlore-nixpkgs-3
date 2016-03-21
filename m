From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How to purge a packages state?
Date: Mon, 21 Mar 2016 09:55:01 +0000
Message-ID: <14099.c199201240@nixpkgs.nixlore.dev>
In-Reply-To: <14099@nixpkgs.nixlore.dev>
References: <14099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14099#issuecomment-199201240
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea how this could look either. But maybe integrate with the garbage collection. E.g. allow to collect `stateful` garbage. This clearly needs to be marked dangerous though.

Yet for the gitlab case, not properly purging the state, results in either a broken gitlab instance, with weird error messages (e.g. pushing through ssh is broken). Or if one forgets to drop the user, the service won't start with a message that the ROLE already exists. One needs to make the mental leap from ROLE to postgres database roles to make sense of it.

I initially tried to drop gitlab from the configuration file, rebuild, re-add it and rebuild again hoping I would be presented with a clean slate. But the system was in an invalid state due to dirty state. And yes, state is something very annoying!

Maybe @fpletz has some idea esp. with respect to gitlab, yet this could be a more general theme I think.
