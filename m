From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't run flyway withouut jarDirs option
Date: Mon, 20 May 2019 11:12:51 +0000
Message-ID: <59687.c493942818@nixpkgs.nixlore.dev>
In-Reply-To: <59687@nixpkgs.nixlore.dev>
References: <59687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59687#issuecomment-493942818
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this error as well. I reported it on: https://github.com/flyway/flyway/issues/2390

Basically we need to change the `default.nix` for flyway so that the `jarDirs` can be set by default to the proper location of `share/flyway/jars`. And then allow the user to override if they need to. I found that if you set `-jarDirs` twice the second invocation will be used. But any wrapper override we use must then be lower precedence than the list here: https://stackoverflow.com/questions/51519491/flywaydb-multiple-config-files-for-migration-is-failing So that even environment variables and config files take precedence.
