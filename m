From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM logs to /var/log rather than journal
Date: Mon, 29 May 2017 19:55:58 +0000
Message-ID: <26172.c304722596@nixpkgs.nixlore.dev>
In-Reply-To: <26172@nixpkgs.nixlore.dev>
References: <26172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26172#issuecomment-304722596
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, indeed lightdm captures the stderr of the X server for its own purposes. How about `-logfile /proc/$$/fd/2` (which should resolve to the bash script's stderr)?
