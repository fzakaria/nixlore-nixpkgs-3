From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-managed mutable state?
Date: Mon, 09 Apr 2018 08:11:54 +0000
Message-ID: <7420.c379670530@nixpkgs.nixlore.dev>
In-Reply-To: <7420@nixpkgs.nixlore.dev>
References: <7420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7420#issuecomment-379670530
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am packaging up libpostal which relies on a mutable state directory to load data. The package even exposes a command to update its data files. Usually these sorts of packages store their state in the HOME directory. But this package isn't associated to being part of a user. So I'm wondering whether it's possible to setup a stateful directory in /var for this package. Note that the location of the data directory must be set at the `configure` command which means at build time.
