From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Old PostgreSQL installations no longer work
Date: Wed, 02 Apr 2014 11:24:32 +0000
Message-ID: <2097.c39319018@nixpkgs.nixlore.dev>
In-Reply-To: <2097@nixpkgs.nixlore.dev>
References: <2097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2097#issuecomment-39319018
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yeah, we did a few things wrong here, fix this by hand i would say, i
also did it. I also need to implement `systemd.services.<name>.createDirs`
to not depend on `su` anymore and prevent these problems in the future.

On Wed, Apr 2, 2014 at 12:04 PM, Oliver Charles notifications@github.comwrote:

> Now that we've renamed the PostgreSQL user to 'postgres', installations
> that used root no longer work:
>
> Apr 02 11:01:44 thor su[32499]: Successful su for postgres by root
> Apr 02 11:01:44 thor su[32499]: pam_unix(su:session): session opened for user postgres by (uid=0)
> Apr 02 11:01:44 thor postgres[32228]: FATAL:  role "postgres" does not exist
>
> This is because we are doing su -u postgres, which attempts to connect as
> the postgres user - but old installations don't have a postgres user.
>
> ##
>
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/2097
> .
