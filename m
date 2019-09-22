From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab service doesn't work on 19.09 if deployed by NixOps
Date: Sun, 22 Sep 2019 18:57:48 +0000
Message-ID: <68841.c533908104@nixpkgs.nixlore.dev>
In-Reply-To: <68841@nixpkgs.nixlore.dev>
References: <68841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68841#issuecomment-533908104
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting this!

The migration issues should hopefully be fixed by #68721.

The secret options are indeed changed and brakes upgrades by design. This, and some other changes, should probably be documented in the release notes, however.

The requirement that `services.gitlab.user` and `services.gitlab.databaseUsername` be identical is only valid if peer authentication is used and thus shouldn't apply to you. You get this error because you have `services.gitlab.databaseCreateLocally` enabled, which also provisions a database for you automatically. However, it feels like this shouldn't be possible, since there's no reason to deploy a local database that we won't connect to.

I'll address these issues in PRs I'm currently working on. :)
