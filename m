From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Mon, 05 Nov 2018 02:26:25 +0000
Message-ID: <48637.c435736579@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-435736579
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have been testing this a bit. I've noticed: The build seems to fail nondeterministically, but I can't seem to pinpoint where.

My experience is sandbox -> failed needing network access, no sandbox -> failed, no sandbox -> success. I can't seem to pin down the issue on my end (and would need it to ignore GC roots), but maybe we can get some info out of hydra (or it was intermittent network issues and will go away).

Desktop seems to work fine, but I'm having (libinput?) issues, my touchpad right-click doesn't work. I can't seem to rule out that that's unrelated (since I built the entire system off of your branch).
