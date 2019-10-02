From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kwallet doesn't unlock on login
Date: Wed, 02 Oct 2019 04:48:46 +0000
Message-ID: <69632.c537333522@nixpkgs.nixlore.dev>
In-Reply-To: <69632@nixpkgs.nixlore.dev>
References: <69632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69632#issuecomment-537333522
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Thanks! Now it works. I cherry-picked the commit from the PR and ran `${pkgs.kwallet-pam}/libexec/pam_kwallet_init` at DE start-up (that was the command the desktop file would have run, so yes, autostarting that desktop file would have worked too). Thanks a lot!
