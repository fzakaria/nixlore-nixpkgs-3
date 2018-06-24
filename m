From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no validation on systemd timer during build time
Date: Sun, 24 Jun 2018 11:46:45 +0000
Message-ID: <18594.c399750489@nixpkgs.nixlore.dev>
In-Reply-To: <18594@nixpkgs.nixlore.dev>
References: <18594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18594#issuecomment-399750489
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is, unfortunately, no possibility to check a systemd unit file without a running systemd daemon, which expects to be process 1. It is simply not a use-case intended by the systemd devs (see `systemd-analyze verify --help`).

What that tells us about systemd/systemd devs is up to each person’s interpretation.

I’ll close because we have to wait for upstream to make that possible.
