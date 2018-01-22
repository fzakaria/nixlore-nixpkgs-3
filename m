From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: su does not retain `XDG_RUNTIME_DIR`
Date: Mon, 22 Jan 2018 20:21:24 +0000
Message-ID: <34042.c359552442@nixpkgs.nixlore.dev>
In-Reply-To: <34042@nixpkgs.nixlore.dev>
References: <34042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34042#issuecomment-359552442
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`su` and `sudo` have always been resetting the environment. It's most likely that systemsettings5 started using some environment variable in a critical way. The issue is not root itself but that you don't have a proper environment set up for running such programs.
To spawn a shell with a different user while preserving the current environment do `sudo -sE`.
