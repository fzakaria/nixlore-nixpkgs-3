From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: init at v1.4.5
Date: Wed, 04 Jul 2018 03:45:00 +0000
Message-ID: <42103.r134229738@nixpkgs.nixlore.dev>
In-Reply-To: <42103@nixpkgs.nixlore.dev>
References: <42103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42103#pullrequestreview-134229738
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Awesome, it runs well :D 

Yeah the --copy-config is a problem. I think the easiest solution would be to wrap the binary with a small shell script that catches the --copy-config flag and does its own copying of the config (with no symlinking), without passing the flag onto the actual glava executable. Feel free to create such a wrapper, but I'm fine without one.

Edit: Let me know whether you wanna try to make the wrapper or not, I'll wait with merging.

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
