From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Let systemd units define their documentation
Date: Mon, 20 Oct 2014 12:21:04 +0000
Message-ID: <4601.c59741777@nixpkgs.nixlore.dev>
In-Reply-To: <4601@nixpkgs.nixlore.dev>
References: <4601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4601#issuecomment-59741777
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's documented, see the configuration.nix manpage. The `description` field is something of a remnant of the old `jobs` option, and not really necessary either. Having a dedicated option has one advantage: type checking. So for instance the `wants` option checks that you specify a list of strings. But for `Documentation` that's not really needed, since unitConfig values are strings anyway.
