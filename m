From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: Set IPFS_PATH globally when daemon is enabled
Date: Fri, 20 Jan 2017 20:29:09 +0000
Message-ID: <21992.c274171960@nixpkgs.nixlore.dev>
In-Reply-To: <21992@nixpkgs.nixlore.dev>
References: <21992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21992#issuecomment-274171960
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The IPFS daemon runs under the `ipfs` user.
If you want to access IPFS content from the system service you should use the HTTP API.

Example:
```
ipfs --api /ip4/127.0.0.1/tcp/5001 version
```

Or you can always init a repo for your user in the respective home directory.
