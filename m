From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current setup of IPFS_PATH is inconvenient.
Date: Sat, 14 Mar 2020 13:55:57 +0000
Message-ID: <82580.c599064461@nixpkgs.nixlore.dev>
In-Reply-To: <82580@nixpkgs.nixlore.dev>
References: <82580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82580#issuecomment-599064461
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround is simple, however I think we should do it for the user because it encourages proper dependencies rather than relying on the system package.

```nix
{
  systemd.globalEnvironment.IPFS_PATH = config.services.ipfs.dataDir;
}
```
