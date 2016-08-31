From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: change default superuser
Date: Wed, 31 Aug 2016 17:59:03 +0000
Message-ID: <18144.c243847703@nixpkgs.nixlore.dev>
In-Reply-To: <18144@nixpkgs.nixlore.dev>
References: <18144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18144#issuecomment-243847703
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, but what I intended was something like:
```
  initdb -U ${if versionOlder config.system.stateVersion "16.09" then "postgres" else "root"}
```
Otherwise, you still have a situation where a system with `stateVersion < 16.09` may or may not have a root user, depending on the previous configurations.
