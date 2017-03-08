From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update from 16.03 to 16.09, problems with /var/setuid-wrappers
Date: Wed, 08 Mar 2017 10:29:17 +0000
Message-ID: <19862.c285005040@nixpkgs.nixlore.dev>
In-Reply-To: <19862@nixpkgs.nixlore.dev>
References: <19862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19862#issuecomment-285005040
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qknight Using bash. To be clear: I added a test case so we can fix. I also tested running as root wich works as intended. @domenkozar's theory:

> It's just in the standard output. My hypothesis is, since you use sudo it's not able to run the migration for the wrappers.

seems to be correct - the combination of `sudo` and `switch` breaks
