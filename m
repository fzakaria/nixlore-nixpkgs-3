From: "otwieracz" <otwieracz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove sqlite patch from sqlite-replication as it's incompatible
Date: Thu, 07 Nov 2019 21:13:10 +0000
Message-ID: <72997.c551266627@nixpkgs.nixlore.dev>
In-Reply-To: <72997@nixpkgs.nixlore.dev>
References: <72997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72997#issuecomment-551266627
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that `sqlite` package is using already autoconfigured sources. `sqlite-replication` however uses raw sources from Github.

With `-replication` approach, there's no `sqlite3.c` by the time patchPhase is executed. And due to `"--disable-amalgamation"` option passed to `./configure` I don't think it ever gets created.
