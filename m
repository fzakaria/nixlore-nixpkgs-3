From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd user services shouldn't run as root and other "non-interactive" users
Date: Mon, 23 Oct 2017 13:38:12 +0000
Message-ID: <30712.c338661443@nixpkgs.nixlore.dev>
In-Reply-To: <30712@nixpkgs.nixlore.dev>
References: <30712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30712#issuecomment-338661443
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are even more user services where this change would be useful. For instance, btsync, gpg-agent and pulseaudio. Maybe we should give each user service an extra option to set for which users the service is started. On the other hand we do have `ConditionUser` which can be overridden in any NixOS config but this is an implementation detail.

For most user services I agree that it doesn't make much sense to run them as root or other non-interactive users. I think this should be the default for all our user services.
