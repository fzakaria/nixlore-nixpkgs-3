From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ZNC module
Date: Sat, 24 May 2014 20:46:27 +0000
Message-ID: <2582.c44099385@nixpkgs.nixlore.dev>
In-Reply-To: <2582@nixpkgs.nixlore.dev>
References: <2582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2582#issuecomment-44099385
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well only for default, like in it's done other modules. If user wants to run user instance, he can do that by just setting dataDir to his home. Also instead of `createUser` flag i would use something like `users.extraUsers = optional (cfg.user == "znc") {`, so if user does not change default user, it would create znc user, but if he changes it's automatically assumed that he already created user.
