From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: support package=mysql57
Date: Mon, 19 Nov 2018 18:32:40 +0000
Message-ID: <49735.c439995543@nixpkgs.nixlore.dev>
In-Reply-To: <49735@nixpkgs.nixlore.dev>
References: <49735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49735#issuecomment-439995543
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm well upstream's change seems like a sensible one then.

To me, it looks like an over-cautious default option whose primary purpose is to make the admin pay attention by giving him a deployment that is not instantly usable. The admin is then forced to either set the password explicitly, or explicitly request empty password.

Real-world installation will have a better mechanism for setting up the password. For example, Gentoo interactively asks for password; Ubuntu uses [socket-based authentication](https://dev.mysql.com/doc/refman/8.0/en/socket-pluggable-authentication.html); MySQL's official APT package also interactively asks for password, and switches to socket-based authentication if no password is provided.

(On a separate note, what should we consider "upstream" - Oracle' MySQL or MariaDB?..)

> Maybe we should do some `stateVersion`-based logic here so that we default to a secure config on nixos in future too.

I would be quite upset if this logic would just call `mysql_install_db` without options and allow it to create a randomized password. I rely on passwordless mysql login in my deployment scripts; how am I supposed to operate mysql if the password is randomized?

On the other hand, it makes sense to make use of [socket-based authentication](https://dev.mysql.com/doc/refman/8.0/en/socket-pluggable-authentication.html), which is a convenient mechanism for granting automatic and secure access to the system's `root` user. The `mysql_install_db` program from both `pkgs.mariadb` and `pkgs.mysql57` seems to support socket-based authentication. `mysql_install_db` from `pkgs.mysql55` doesn't seem to support it, but it's not a big deal: the module will have to differentiate between `pkgs.mariadb`, `pkgs.mysql55` and `pkgs.mysql57` anyway.

In any case, this may become a topic for another PR; for this one, initializing with empty password is the most logical thing to do.
