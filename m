From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tt-rss service broken with mysql
Date: Tue, 27 Feb 2018 12:08:41 +0000
Message-ID: <35469.c368853245@nixpkgs.nixlore.dev>
In-Reply-To: <35469@nixpkgs.nixlore.dev>
References: <35469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35469#issuecomment-368853245
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I know hwat's going on here:

If no database password is specified (as you did when this is your full config), this tries to use Unix socket authentication, as `ensureUsers` sets that as authentication mechanism for the created users. The problem comes from the fact that `preStart` and therefore the `mysql` command is run as root, but then the root user tries to execute mysql commands using `mysql -u tt_rss`, which gets denied because the `root` user is not the `tt_rss` user. So it is the *authentication* that fails here, the root user would actually *have* the required permissions to execute the SQL statements if he tried to authenticate as the mysql `root` user, by *not* specifying `-u tt_rss`.

As the sql operations only require the privileges of the `tt_rss` user (or at least it seems for me that way from looking at the code, correct me if I'm wrong), the proper fix would actually be to run the mysql command as `tt_rss` user via sudo, essentially copying the sudo call from the pgsql branch for the `mysql` command.

So you were on the right track with `sudo`, and @jtojnar explained exactly why this still didn't work: sudo needs to be moved into the command substitution.

(author of the `services.mysql.ensure*` attributes here)
