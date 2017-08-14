From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix gogs service in the absence of any passwords
Date: Mon, 14 Aug 2017 06:13:44 +0000
Message-ID: <27950.c322107930@nixpkgs.nixlore.dev>
In-Reply-To: <27950@nixpkgs.nixlore.dev>
References: <27950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27950#issuecomment-322107930
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this is probably my fault from the changes in #25116.

Thanks for identifying it @jgertm. Your fix leaves `#dbpass#` unsubstituted in `gogs.ini` though.

What I tried (which works seems to work for all 4 cases) is removing the string `mkIf (cfg.database.password != "")`.
