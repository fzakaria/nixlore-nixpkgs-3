From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex fails to start due to permissions problem
Date: Tue, 21 Mar 2017 20:08:37 +0000
Message-ID: <24090.c288202548@nixpkgs.nixlore.dev>
In-Reply-To: <24090@nixpkgs.nixlore.dev>
References: <24090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24090#issuecomment-288202548
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like permissions on /var/lib/plex/.skeleton aren't set properly after being created the first time.

[This fixed the problem for me](https://github.com/dtzWill/nixpkgs/commit/2ffcb153995c9ab90d8bfc9d3498a3e8bcaf06e7).

Since the 'plex' package doesn't put anything in 'bin' I think we can leave the library problem alone and just fix the permissions issue.

Sorry for the misdirection, can someone review/cherry-pick that commit?
