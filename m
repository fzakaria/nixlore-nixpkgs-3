From: "leocp1" <leocp1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rasdaemon: init at 0.6.4
Date: Sun, 10 Nov 2019 21:36:31 +0000
Message-ID: <73149.c552236924@nixpkgs.nixlore.dev>
In-Reply-To: <73149@nixpkgs.nixlore.dev>
References: <73149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73149#issuecomment-552236924
X-GitHub-Login: leocp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your suggestions! I have pushed most of them.

> How have you tested this program?

I manually ran the `rasdaemon` and `ras-mc-ctl` programs with every command line option, and checked that they seemed to run successfully.

There are tests under TESTING in rasdaemon's README (https://github.com/mchehab/rasdaemon/blob/v0.6.4/README) that should probably be in `nixos/tests`, but I have not added them.

Are these tests required? (I believe the similar `mcelog` package is not tested either).
If these tests are required, should the `contrib` scripts install to a split `dev` output? Should the `mce-inject`/`mce-test`/`aer-inject` programs be separated into their own packages?

> Why not get it on pagure? There they already have version 0.6.4-2

* Pagure does not have any release tarballs: https://releases.pagure.org/rasdaemon
* The latest commit on the main repository
  (http://git.infradead.org/users/mchehab/rasdaemon.git) is 0.6.4.
  The tag debian/0.6.4-2 on pagure just changes debian packaging files.

Another alternative to consider would be to use the github release, since the official tarball from infradead does not contain the `contrib` folder mentioned in the TESTING section.

> Use | instead of / for the sed delimiter. Then you don't need so much escaping :)

Sed delimiter replacement only applies to the 's' command. :(
(http://www.gnu.org/software/sed/manual/sed.html#The-_0022s_0022-Command)
