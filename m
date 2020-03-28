From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: don't leave vde1.ctl around
Date: Sat, 28 Mar 2020 23:08:20 +0000
Message-ID: <83598.c605531614@nixpkgs.nixlore.dev>
In-Reply-To: <83598@nixpkgs.nixlore.dev>
References: <83598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83598#issuecomment-605531614
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli actually the mode can be set by `vde_switch --dirmode`, used that instead. Also if we kill `vde_switch` with `SIGTERM` instead of `SIGKILL` it deletes the directory for us, that might be even better. PTAL
