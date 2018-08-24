From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: deprecation, warnRenamed, release constants
Date: Fri, 24 Aug 2018 14:18:28 +0000
Message-ID: <19315.c415772897@nixpkgs.nixlore.dev>
In-Reply-To: <19315@nixpkgs.nixlore.dev>
References: <19315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19315#issuecomment-415772897
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am operating only under the assumption that there is a need or want to remove compatibility aliases.

Though, something similar would be needed if something is going to be dropped, right? Dropping something from Nixpkgs will cause issues to the end-users (we can easily manage the change inside Nixpkgs).

* * *

About complicating with pre-deprecation:

This is for end-user user-friendliness. The warnings *will* cause headaches to the end-user using additional tools built on top of nixpkgs. The integrator (a nixpkgs user that *built* the tool built on top of nixpkgs) would be expected to follow up with the news (reading the release notes, hoping it made it in) or better with the option, using the the option opting-in for the warning one release beforehand. This is not for the simple "nixpkgs and nixpkgs users" situation, but one that has to be thought of, users using tools built by other users of nixpkgs.

* * *

I will add a bit, and maybe be a bit harsh:

Let's not stop or stall the discussion about the deprecation feature *because there is no need since we can keep compatibility aliases*. Please either review under the assumption the feature being implemented in whole is required and needed, or reject the feature as a whole if undesirable. Right now the half-rejection-because-we-keep-everything makes this a less desirable feature to look at and work on since there's a heavyweight decision maker casting a negative cloud over the future of the feature.

In the event the feature is desirable only or some uses, and a technical solution does not exist restricting its use (e.g. dropping aliases for renamed attributes), it'll have to be documented and rely on the committers/members to review appropriately.
