From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightdm: hardcode path to plymouth
Date: Sun, 13 Oct 2019 19:26:13 +0000
Message-ID: <71064.c541449750@nixpkgs.nixlore.dev>
In-Reply-To: <71064@nixpkgs.nixlore.dev>
References: <71064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71064#issuecomment-541449750
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Before:

nix path-info -Sh nixpkgs.lightdm
/nix/store/j23swdlw9iiwi6j30qpq7br2jikdc167-lightdm-1.30.0	 227.7M

After:
nix path-info -Sh ./result
/nix/store/p60cb9ykylsig1dwg7fwn3q1lsmyzbqa-lightdm-1.30.0	 236.3M
```

So it's very small because they depend on the same things.
