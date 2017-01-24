From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: Set IPFS_PATH globally when daemon is enabled
Date: Tue, 24 Jan 2017 17:00:33 +0000
Message-ID: <21992.c274866964@nixpkgs.nixlore.dev>
In-Reply-To: <21992@nixpkgs.nixlore.dev>
References: <21992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21992#issuecomment-274866964
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay :)

Maybe I have the wrong idea how your setup looks like.
When running ipfs under a user (in the service default it is `ipfs`) the repo is read-only for other users since
`.ipfs/blocks` and `.ipfs/datastore` are **755** and `.ipfs/keystore` is **700**. So setting `IPFS_PATH` for other users allows them only to read data, so most IPFS commands will not work (`ipfs add` etc.).
If one wants to write data, the clean solution would be to use the HTTP API or to create a repository within $HOME and a systemd user unit which starts a dedicated daemon for that user if needed (listening on different ports or even in a separate network namespace).

Wrapping `ipfs` to include the local api is an option - however it will only work for this specific use case (needs to be overwritten for others). Bear in mind that this also changes the expected behavior (ipfs has its data in `~/.ipfs` vs api contacts the system daemon automagically).

As for the `IPFS_PATH`, I don't think that this is a good idea - maybe someone else has an opinion.
