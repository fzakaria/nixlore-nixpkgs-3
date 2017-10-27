From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd user services shouldn't run as root and other "non-interactive" users
Date: Fri, 27 Oct 2017 10:08:06 +0000
Message-ID: <30712.c339931001@nixpkgs.nixlore.dev>
In-Reply-To: <30712@nixpkgs.nixlore.dev>
References: <30712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30712#issuecomment-339931001
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I had in mind was having something like `runAsRoot` boolean option, or, even better, similar to what @fpletz proposed having something like a `users` option, where you could define the users to run the service for, or, other way round, having a `services` option in user definition, where the services, that should run would be cofigured.
Another idea was that maybe it could be abstracted somehow... like being able to specify non-interactive users, for whom "interactive" services would not get started.

By the way, shouldn't all `systemd.user.services` only run for non-root users anyway?
