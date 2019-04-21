From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nzbget: Fix script for copying default config file template
Date: Sun, 21 Apr 2019 21:44:02 +0000
Message-ID: <51235.r228927666@nixpkgs.nixlore.dev>
In-Reply-To: <51235@nixpkgs.nixlore.dev>
References: <51235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51235#pullrequestreview-228927666
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse you're right - Seems I missed some bits here - added my comments, too.

@WhittlesJr when looking at reducing complexity anyhow:

Is it common to run nzbget as a regular user, or is running as a service more common? In that case, we could use `DynamicUser=true`, and avoid allocating (and asking for) users and groups alltogether.
