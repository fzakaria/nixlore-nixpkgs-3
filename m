From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken PostgreSQL with plugins
Date: Wed, 26 Jun 2019 19:38:28 +0000
Message-ID: <63805.c506016239@nixpkgs.nixlore.dev>
In-Reply-To: <63805@nixpkgs.nixlore.dev>
References: <63805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63805#issuecomment-506016239
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the nixos test `tests.postgis` fails due to this issue.


~~~
master: must succeed: sudo -u postgres psql -c 'CREATE EXTENSION postgis;'
master# [   29.985279] sudo[759]:     root : TTY=hvc0 ; PWD=/tmp ; USER=postgres ; COMMAND=/run/current-system/sw/bin/psql -c CREATE EXTENSION postgis;
master# [   29.994633] sudo[759]: pam_unix(sudo:session): session opened for user postgres by (uid=0)
master# [   30.016523] ix79gg4d21zlp9lw60ghi7smq1f1grnj-unit-script-postgresql-start[718]: 2019-06-25 23:42:39.937 GMT [761] ERROR:  could not open extension control file "/nix/store/39q5r39kza86crfvnh3851157w17sr24-postgresql-and-plugins-11.3/share/postgresql/extension/postgis.control": No such file or directoryERROR:  could not open extension control file "/nix/store/39q5r39kza86crfvnh3851157w17sr24-postgresql-and-plugins-11.3/share/postgresql/extension/postgis.control": No such file or directory
master#
master# [   30.026729] ix79gg4d21zlp9lw60ghi7smq1f1grnj-unit-script-postgresql-start[718]: 2019-06-25 23:42:39.937 GMT [761] STATEMENT:  CREATE EXTENSION postgis;
master# [   30.032121] sudo[759]: pam_unix(sudo:session): session closed for user postgres
master: exit status 1
~~~
