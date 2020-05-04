From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd: don't install home.conf example
Date: Mon, 04 May 2020 10:47:03 +0000
Message-ID: <85368.c623392365@nixpkgs.nixlore.dev>
In-Reply-To: <85368@nixpkgs.nixlore.dev>
References: <85368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85368#issuecomment-623392365
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/home shouldn't be automatically created by systemd either.  We have
never even enforced that home directories live in /home, and we've been
creating it fine for ourselves when it actually is needed forever.

If we really need to create a btrfs subvolume for the three users using
it, we can do that in a way that doesn't break existing setups like this
broke mine.  (/home is my home directory, and it's read-only to avoid
untracked state being written there by applications.  With this change,
it was silently being set to read-write every boot, and even finding out
why this was happening wasted hours of my time bisecting Nixpkgs.)

The systemd files are even called "example"s.  They're clearly supposed
to be something that can be adjusted by the distribution.  And since our
distribution has always let home directories be placed wherever the user
wants, we should not be applying policy to /home.

Applying the NixOS overrides first is a good start, but it prints a
warning during the activation process, which has otherwise always been
completely silent (and just as well -- can you imagine how annoying a
noisy activation process would be, given how often it runs?).
