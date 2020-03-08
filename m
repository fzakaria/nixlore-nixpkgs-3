From: "lucafavatella" <lucafavatella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: add emulator v29.3.6
Date: Sun, 08 Mar 2020 15:01:11 +0000
Message-ID: <78623.c596214927@nixpkgs.nixlore.dev>
In-Reply-To: <78623@nixpkgs.nixlore.dev>
References: <78623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78623#issuecomment-596214927
X-GitHub-Login: lucafavatella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR seems still current - as I do not see reference to emulator 29 in master.

(I am having a quick look at the androidenv-related PRs - hence this comment.)

----

I understand this PR is meant to be a short term solution for getting emulator 29 until the script for automatic generation of the related config is fixed and re-run.

> The bash script to automatically generate the packages derivation seems to be broken ...

I understand the script in question is `generate.sh`, whose usage is [documented](https://github.com/NixOS/nixpkgs/blob/4120419e10d1edcf9f3835b6e1e3ffe8f285b56d/doc/languages-frameworks/android.section.md#updating-the-generated-expressions).

I wonder if the project has a way (CI cron weekly job?) for periodically checking for these kinds of semi-automatically generated configurations:
- Whether the invocation of `generate.sh` still succeeds.
- Whether the invocation of `generate.sh` still generates the same output - so if some body has to call it manually it still works predictably.
- Whether new version are available (and ideally automatically prepare a PR).
