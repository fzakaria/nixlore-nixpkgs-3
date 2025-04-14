From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall improvements/suggestions/discussion
Date: Mon, 14 Apr 2025 07:00:01 +0000
Message-ID: <21974.c2800661013@nixpkgs.nixlore.dev>
In-Reply-To: <21974@nixpkgs.nixlore.dev>
References: <21974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21974#issuecomment-2800661013
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been debugging a (luckily rare) issue when I noticed that a failed firewall reload went unnoticed. It appears that a while ago systemd decided not to propagate service reload failures to the unit status: https://github.com/systemd/systemd/pull/13098/files

This causes errors in reloads to go unnoticed when monitoring for failed units and thus can leave a broken firewall. I don't have a specific solution to this, but I think this plays into the "atomic replacement" discussion.

As a workaround we'll likely implement a marker file that the scripts can touch when configuring the firewall - and clean up when finished.
