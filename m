From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: limit size of systemd journal to 256M by default
Date: Tue, 06 May 2014 10:29:30 +0000
Message-ID: <2539.c42286678@nixpkgs.nixlore.dev>
In-Reply-To: <2539@nixpkgs.nixlore.dev>
References: <2539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2539#issuecomment-42286678
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default seems pretty reasonable to me. 256 MB isn't much, especially for servers. In fact, I've been annoyed a few times when journals got removed prematurely.

Getting the tail should not depend on the size of the journal, assuming you're doing "journalctl -n" and not "journalctl | tail" :-)
