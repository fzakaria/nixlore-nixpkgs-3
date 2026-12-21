From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: don't propagate breeze-icons dev output
Date: Mon, 21 Dec 2026 15:44:09 +0000
Message-ID: <605144.c7917694333@nixpkgs.nixlore.dev>
In-Reply-To: <605144@nixpkgs.nixlore.dev>
References: <605144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605144#issuecomment-7917694333
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221154409.RcPiK5eGUdqPnc__zHpfgYqLeO19tziVUBVNtJrSqAM@z>

The hook from `hicolor-icon-theme` automatically symlinks the parent themes. Using `propagatedBuildInputs` would also pull in the dev output of `hicolor-icon-theme` into the closure, this is probably acceptable here, as it's negligible in size (~175 KiB). Another option would be to give papirus a dev output.
