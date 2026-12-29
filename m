From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surrealdb: 3.0.0 -> 3.3.5; surrealdb-surrealkv: 3.0.0 -> 4.0.2; surrealdb-rocksdb: init at 11.0.0-4-unstable-2026-04-27
Date: Tue, 29 Dec 2026 20:24:55 +0000
Message-ID: <584181.c8198803364@nixpkgs.nixlore.dev>
In-Reply-To: <584181@nixpkgs.nixlore.dev>
References: <584181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584181#issuecomment-8198803364
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada:

> Its fine to backport this for 26.11, but we should probably update to 4.x on unstable with a release note
> what do you think ?

Sounds reasonable to me. Plus, it gives 1 release cycle for people on stable to migrate to surrealkv backend or use different package altogether. 

So the plan is:

* Backport this PR to stable (26.11) -- ***@***.*** + ***@***.***; ***@***.***
* During backport, need to move release note changes from `27.05` to `26.11`
* New merge request on master to advance surrealdb to 4.0.2 and delete surrealdb-surrealkv and surrealdb-rocksdb packages
* Amend 27.05 release note to mention aforementioned changes
