From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: Set IPFS_PATH globally when daemon is enabled
Date: Mon, 08 May 2017 14:27:21 +0000
Message-ID: <21992.c299882216@nixpkgs.nixlore.dev>
In-Reply-To: <21992@nixpkgs.nixlore.dev>
References: <21992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21992#issuecomment-299882216
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware of this PR before, I just created #25531. This fix here doesn't work I'm pretty sure, since `environment.variables` can't be set from a module as by my testing. In my PR I'm creating a wrapper around ipfs with `IPFS_PATH` set. I think that's the better approach to it instead of using the `--api` option in my opinion. I'd really like this to get fixed, since the current `dataDir` config option doesn't do *anything* useful.

I'm not sure about the directory permissions, I'll still have to test `ipfs add` (when I got it built again). I think it's reasonable to allow any user in the `ipfs` group to have full access to the system wide daemon for now. I believe the developers of ipfs themselves aren't really certain on how multi-user systems are going to be handled.
