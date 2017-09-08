From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quasselcore doesn't work because qt5 libs don't have sqlite plugin enabled
Date: Fri, 08 Sep 2017 14:16:49 +0000
Message-ID: <28911.c328115185@nixpkgs.nixlore.dev>
In-Reply-To: <28911@nixpkgs.nixlore.dev>
References: <28911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28911#issuecomment-328115185
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the Quassel service actually install the daemon into the system environment, or does just put an absolute store path in `ExecPath=` for the service? If the latter, it (unfortunately) should not be expected to work. If the former, we are probably assuming something is set in the environment that systemd doesn't do.
