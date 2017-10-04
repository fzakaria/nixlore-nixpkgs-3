From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: reload instead of restart
Date: Wed, 04 Oct 2017 19:31:08 +0000
Message-ID: <24476.c334264739@nixpkgs.nixlore.dev>
In-Reply-To: <24476@nixpkgs.nixlore.dev>
References: <24476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24476#issuecomment-334264739
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz The issue you were seeing during rebuilds (killing a process while doing a reload) causes systemd to think the process has failed? I can see how this is the intended behavior from systemd.

Would it be possible for NixOS itself to know whether to reload or restart the process during the switch? Maybe something like `systemd.services.<name>.restartTriggers`, but for reloads?
