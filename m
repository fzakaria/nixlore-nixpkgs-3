From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd service: Move mutable configs to /var
Date: Fri, 18 Dec 2015 14:47:37 +0000
Message-ID: <11809.c165794543@nixpkgs.nixlore.dev>
In-Reply-To: <11809@nixpkgs.nixlore.dev>
References: <11809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11809#issuecomment-165794543
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor sorry, forgot to address this:
With this PR additional files will be copied but existing files (possibly modified by a user) will not be changed. The risk of running anything stale (that was not explicitly modified by a user) is low.
Furthermore the last changes on the upstream config files were done over 2 years ago (some even 4 or 6 years ago) so this is a very rare thing.

Is this "good enough"? If not is there some common approach how to solve issues like this in NixOS?
