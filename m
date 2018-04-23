From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osquery: 2.5.2 -> 3.2.2
Date: Mon, 23 Apr 2018 05:32:22 +0000
Message-ID: <39336.c383459019@nixpkgs.nixlore.dev>
In-Reply-To: <39336@nixpkgs.nixlore.dev>
References: <39336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39336#issuecomment-383459019
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I run your command as root for the daemon (and having corrected --database-path to --database_path) it gives me this error:

Ouch, that's been an avoidable typo, thx! :/

> It seems to have the logger path set to "" at that point :/

As stated in the docs (https://github.com/facebook/osquery/blob/3.2.3/docs/wiki/deployment/logging.md) they write files into the `logger_path`, so they expect it to be a directory.

The module creates the `logger_path` in the *preStart* hook of the `systemd` service as well, so I guess that this is the expected behavior.
