From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not allowed to have a loginless system
Date: Fri, 08 Nov 2019 07:00:29 +0000
Message-ID: <73003.c551410476@nixpkgs.nixlore.dev>
In-Reply-To: <73003@nixpkgs.nixlore.dev>
References: <73003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73003#issuecomment-551410476
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>There are reasons to want a system, that has no user that can log in by SSH or with their password, for example in a declarative container

Is it an option to set a randomly-generated `hashedPassword` (the hash itself would be generated, not obtained by honestly hashing a password)? Recovering the password from such a hash is probably harder than a lot of other attack vectors.

But an override «doLockOutEveryone» sounds fine.
