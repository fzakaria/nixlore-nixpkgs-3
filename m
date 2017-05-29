From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM logs to /var/log rather than journal
Date: Mon, 29 May 2017 19:46:47 +0000
Message-ID: <26172.c304721394@nixpkgs.nixlore.dev>
In-Reply-To: <26172@nixpkgs.nixlore.dev>
References: <26172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26172#issuecomment-304721394
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg `-logfile /dev/stderr` didn't work on its own to capture output of X. With `-logfile /dev/null` + `systemd-cat` for X and `--debug` for lightdm output of both is captured (in the journal that is). Or did I misunderstand what you are saying?
