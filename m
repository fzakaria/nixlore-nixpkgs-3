From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-info broken on nixos-rebuild
Date: Sun, 04 Mar 2018 17:50:52 +0000
Message-ID: <36268.c370248748@nixpkgs.nixlore.dev>
In-Reply-To: <36268@nixpkgs.nixlore.dev>
References: <36268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36268#issuecomment-370248748
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like I said, we need to address this problem properly at some point anyway so we might as well do it now.

Maybe `nixos-rebuild` should do something like this:

* If the running daemon version is less than 1.12preXXX (whatever the lowest required version is), then

   * If the schema version hasn't changed between the running and the new version, then use the new version to build, bypassing the daemon. This is unproblematic because there is no schema change.

   * If the schema version *has* changed, then print a fatal error unless the user has specified `--allow-schema-upgrade`. Otherwise, make a dump of the database, print some instructions on how to revert the database if necessary, and then proceed as above (i.e. build with the new version).

* If the running daemon version is recent enough, do what we currently do (i.e. evaluate but don't build with the new version).
