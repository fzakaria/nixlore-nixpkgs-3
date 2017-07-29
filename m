From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The piwik documentation for setting up the database don't work for any mysql packages in nixpkgs.
Date: Sat, 29 Jul 2017 16:38:23 +0000
Message-ID: <27703.c318842567@nixpkgs.nixlore.dev>
In-Reply-To: <27703@nixpkgs.nixlore.dev>
References: <27703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27703#issuecomment-318842567
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ALTER USER line just shouldn't be there. Damn, wrong paste, that is from my personal setup for securing the mysql root user. It is not needed for the piwik database setup at all. Could you test the setup with just skipping that command?

(unrelated to piwik itself: Note that the nixos mysql root user needs no authentication whatsoever by default and you either want to use socket authentication or set a password. While the update on mariadb 10.2 is not done / mysql 5.7 is not usable, you can have socket authentication with `UPDATE mysql.user SET plugin='unix_socket' WHERE user='root';` instead of `ALTER USER` on mariadb 10.1 (that's what I use) and mysql 5.5.)
