From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-twitch: init a unstable-2019-05-20
Date: Tue, 29 Oct 2019 09:44:54 +0000
Message-ID: <72217.c547337999@nixpkgs.nixlore.dev>
In-Reply-To: <72217@nixpkgs.nixlore.dev>
References: <72217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72217#issuecomment-547337999
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @worldofpeace. This builds, but now it fails at runtime with an error:

```
[cole@xeep:~/code/nixpkgs]$ $(nix-build -A gnome-twitch)/bin/gnome-twitch
```

results in a detail error:

`Unable to fetch items because: Unable to send message to 'https://api.twitch.tv/kraken/streams?limit=18&offset=0&broadcaster_language=' with category 'gt-item-container' because: TLS support is not availableTLS support is not available`
