From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd fails at step STATE_DIRECTORY on semi-clean install
Date: Mon, 12 Aug 2019 10:54:24 +0000
Message-ID: <64922.c520379009@nixpkgs.nixlore.dev>
In-Reply-To: <64922@nixpkgs.nixlore.dev>
References: <64922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64922#issuecomment-520379009
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc systemd will automatically nonprivate -> private. They recently added code to migrate private -> nonprivate. https://github.com/systemd/systemd/issues/12131. Maybe we should backport those patches and scrap the stateVersion migration thing.
