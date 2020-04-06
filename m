From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Mon, 06 Apr 2020 20:41:11 +0000
Message-ID: <61923.c610025477@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-610025477
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derailed a bit from @pvgoran 's the initial report, so let me try to explain what happened:

#### Before `615f8b8982b26bbb1a3e202be020d27a9f205c62`
The gitea module had a pre-startup script that was checking for a small text file `db-created`. If that didn't exist, it created a database user and database with how the nixos configuration was configured at that point in time.
Afterwards, it created the `db-created` file to not do that next time.
In case of mysql, it didn't set up a database at all, but crashed during startup

#### After `615f8b8982b26bbb1a3e202be020d27a9f205c62`
The gitea module offloaded the task of creating a database and username in case they don't already exist to the `services.{mysql,postgresql}.ensure{Databases,Users}`

#### On every bootup, before and after above commit
Gitea assembles the config based from the current NixOS configuration and annotates it with the currently configured database parameters.

With the `ensure*` options, things like password changes won't get applied to the  database, only to the gitea configuration, as the semantics of `ensureUser` don't update passwords (they only create if it doesn't exist, as they can't distinguished admin changes from configuration changes)
Likewise, the previous postgresql initialization code only ran once and never updated database parameters, as the `db-created` file existed.

#### Switching to 19.09
In your case, you only saw an evaluation error, meaning switching your configuration bailed out early, as the NixOS module system noticed a configuration problem in your configuration, as you had `createDatabase` set to true, but differing database and system users (and the automatic database module doesn't cover that):

> "services.gitea.database.user must match services.gitea.user if the database is to be automatically provisioned"

In that case, the system prompted to do this manually, by setting `createDatabase` to false and doing it manually.
Showing these kind of errors during evaluation is actually preferrable over throwing you into a broken-configured gitea installation after switching to the new system.

Systems always get tricky when there's state involved. Database initialization is even more tricky, as we don't want to risk accidentially creating users' data.
https://github.com/NixOS/nixpkgs/pull/84146 brings up some of the points, and why database and database user creation needs to be more explicit, and better documented.

We should indeed have added a release note to 19.09, and could still backport it.
What do you think of the following release note entry?

17e780db10fd1348519affa2b2e575b806ab6e27
