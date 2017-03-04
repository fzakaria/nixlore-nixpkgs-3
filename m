From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hydra.nixos.org database deadlock
Date: Sat, 04 Mar 2017 13:52:35 +0000
Message-ID: <23486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23486
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

* Jobset nixos:release-17.03
* https://hydra.nixos.org/jobset/nixos/release-17.03#tabs-errors 
* Errors occurred at 2017-03-04 14:17:53.
~~~
DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR:  deadlock detected
DETAIL:  Process 5915 waits for ShareLock on transaction 44956751; blocked by process 32048.
Process 32048 waits for ShareLock on transaction 44956742; blocked by process 5915.
HINT:  See server log for query details.
CONTEXT:  while updating tuple (2232940,2) in relation "builds" [for Statement "UPDATE Builds SET iscurrent = ? WHERE ( ( iscurrent = ? AND jobset = ? AND project = ? ) )" with ParamValues: 1='0', 2='1', 3='release-17.03', 4='nixos'] at /nix/store/yd7k49dipf8l4c4r7z8ccsasvi7cl2hs-hydra-0.1.1234.abcdef/bin/.hydra-eval-jobset-wrapped line 642
~~~

cc @domenkozar

## Technical details

* official hydra service

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23486
