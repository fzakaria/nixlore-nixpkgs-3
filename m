From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add piwik package and service
Date: Wed, 24 May 2017 21:29:10 +0000
Message-ID: <25266.c303857162@nixpkgs.nixlore.dev>
In-Reply-To: <25266@nixpkgs.nixlore.dev>
References: <25266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25266#issuecomment-303857162
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alphor I guess you're right, it's enough for one PR. I documented loose ends, rebased, rewrote history, wrapped everything up and put together #26073. Database and setup improvements can wait for an update, and need some base work being done in nix / piwik.

With socket auth correctly set up, you don't need any password at all, i.e. the piwik unix user under which php-fpm is run can connect as piwik@localhost to mysql without a password, but other unix users are not allowed to connect as piwik@localhost. I really wonder why this is used nowhere in NixOS as it reduces state as well as secrets, probably no one knows about it, like me a week ago? 😉 If you're interested in this and want to test it once I was able to put something together, I can mention you again. 😄

In principle, I executed this, which alters the root user (instead of adding a root password) and creates a piwik user to use that method.
```
INSTALL PLUGIN unix_socket SONAME 'auth_socket';
ALTER USER root IDENTIFIED VIA unix_socket;
CREATE DATABASE piwik;
CREATE USER 'piwik'@'localhost' IDENTIFIED VIA unix_socket;
GRANT ALL PRIVILEGES ON piwik.* TO 'piwik'@'localhost';
```
Then you can leave the password empty in the piwik setup, but you need to replace the wizard's default database host of `127.0.0.1` with `localhost` to make it work.
