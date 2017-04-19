From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unclutter: Fix default value of $DISPLAY
Date: Wed, 19 Apr 2017 16:17:22 +0000
Message-ID: <24601.c295329230@nixpkgs.nixlore.dev>
In-Reply-To: <24601@nixpkgs.nixlore.dev>
References: <24601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24601#issuecomment-295329230
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm hmm. but you'd also have to import-env DISPLAY into the systemd user instance, right (as the systemd user instance does not expose DISPLAY to services by default afaik)? Also, isn't there only one systemd user instance for all sessions if a single user? What happens if a user is logged into multiple graphical terminals?

Perhaps we should merge this in the mean time, and remove it again when we figure out a proper solution. I don't think that this will hurt too much, no?
