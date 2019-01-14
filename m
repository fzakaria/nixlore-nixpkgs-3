From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zoneminder: init at 1.32.3 and add NixOS module
Date: Mon, 14 Jan 2019 04:29:03 +0000
Message-ID: <53495.c453899942@nixpkgs.nixlore.dev>
In-Reply-To: <53495@nixpkgs.nixlore.dev>
References: <53495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53495#issuecomment-453899942
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to disable the tests/checks for the perlPackages.SysCPU packages as they seems to fail on aarch64. I think perl packages are not run on hydra for aarch64

Isn't the case that the packages are not built on aarch64 because the tests fail (for whatever reason)?

> I had to figure out how to configure MySQL/MariaDB first as the service doesn't automatically configure the database. This might be a nice enhancement.

The DB user used by ZM shouldn't have permissions to create databases and database users. Of course we could use the nixos mechanism to create the db, but that assumes that the database is on the same host. This is the reason I didn't do this as my ZM install is different from the DB. Maybe the nicest option is to update the description for ```enable``` to inform the user and add a new option to create the database. Any thoughts?
