From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moving tt-rss root after setting up service fails because of existing role
Date: Tue, 03 Sep 2019 20:57:40 +0000
Message-ID: <66260.c527636917@nixpkgs.nixlore.dev>
In-Reply-To: <66260@nixpkgs.nixlore.dev>
References: <66260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66260#issuecomment-527636917
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I see the issue. The module knows that the database has been created by leaving an empty file at `${cfg.root}/.db-created`. So if it can't find it, it will try to create the user and database, but in your case that fails. So to fix it, just run `touch /path/to/root/.db-created` and restart the service. Otherwise moving the root should pose no problem as it's recreated every time anyways.
Note that the version of this service currently on master does the check differently so it won't need this hack.
