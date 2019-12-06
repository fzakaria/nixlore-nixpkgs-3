From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] gitea: 1.9.6 -> 1.10.1
Date: Fri, 06 Dec 2019 09:16:26 +0000
Message-ID: <73741.c562495385@nixpkgs.nixlore.dev>
In-Reply-To: <73741@nixpkgs.nixlore.dev>
References: <73741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73741#issuecomment-562495385
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh a bit off-topic, but the linked issue was a bug causing nix store paths to be persisted in state files. I don't really see how this is an argument in favor or against update policies - it was broken all the time, and a NixOS specific patch was added to make these entries more stable for all newly inserted entries. It didn't have anything to do with the GitLab version that was used - it did break every time store paths were garbage collected, and entries referred to an old version of gitlab-shell.

Regarding gitea:

I agree if there are no imminent security issues with the current gitea version in stable, it could stay at that version  - as you described, people could always pull in things from unstable by passing a custom `gitea.package`.

However, I also wouldn't strongly advocate against the maintainers of the gitea package to decide to just keep it in sync with master (There were some security issues without CVEs issued in gitea in the past). I'd leave that decision to them.

I wouldn't assume `gitea` breaks API on purpose, same for GitLab.
