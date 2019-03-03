From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Sun, 03 Mar 2019 14:27:22 +0000
Message-ID: <56720.c469028310@nixpkgs.nixlore.dev>
In-Reply-To: <56720@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#issuecomment-469028310
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @danbst I've tried a couple variants of the "GRANT" sql you posted but I'm still having some trouble. Given I'm not very familiar with postgresql dialect I'm probably missing something very obvious and thought you might save me a few more minutes banging my head on it.

`$PSQL -tAc "GRANT ${permission} ON DATABASE ${database} TO ${user.name}"`

This generates the code you posted `$PSQL -tAc "GRANT ALL PRIVILEGES ON redmine.* TO redmine"` but I get this error:

ERROR:  syntax error at or near "."
LINE 1: GRANT ALL PRIVILEGES ON redmine.* TO redmine

Aside from that, everything else look good?
