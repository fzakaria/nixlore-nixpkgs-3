From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zoneminder: fix some issues with database.createLocally option
Date: Sun, 23 Jun 2019 12:05:21 +0000
Message-ID: <63622.c504745347@nixpkgs.nixlore.dev>
In-Reply-To: <63622@nixpkgs.nixlore.dev>
References: <63622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63622#issuecomment-504745347
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg I think you're missing the part I emphasized. I emphasized **first**. As in only the **first** time `mysql` starts up. Not the second. Or third. Just the **first**.

For example, if `mysql` is already installed and running on your system, then you install `zoneminder` the database won't be provisioned as desired.

The `initialDatabases` option is moreso for end users I would imagine, and shouldn't really be used in nixos itself that often (if ever). The same is true for the `initialScript` option.
