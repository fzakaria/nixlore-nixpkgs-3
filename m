From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: remove scp support via libssh2
Date: Tue, 29 Dec 2026 10:21:29 +0000
Message-ID: <608572.c8182271607@nixpkgs.nixlore.dev>
In-Reply-To: <608572@nixpkgs.nixlore.dev>
References: <608572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608572#issuecomment-8182271607
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229102129.48mQQAXiNWNN7anHe4WfQVb13tYPepPx8hz4wPXnZoY@z>

> I think it makes sense to keep libssh2 support for `pkgs.curlFull`, and just remove it from `pkgs.curl`

I agree. A naive search I did yesterday revealed at least one consumer with no easy way to disable SCP/SFTP support: https://github.com/systemd/casync/blob/b4b7e5606f785572b78a43626a27a45fe3df2fbd/src/casync-http.c#L452-L457

Edit: while this is part of the systemd org, it is a leaf package and not consumed by anything else in nixpkgs or NixOS.
