From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreadable hydra build logs
Date: Mon, 06 Aug 2018 19:15:43 +0000
Message-ID: <44337.c410821814@nixpkgs.nixlore.dev>
In-Reply-To: <44337@nixpkgs.nixlore.dev>
References: <44337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44337#issuecomment-410821814
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @edolstra for fixing this!

Until the fix reaches hydra builders, here's a workaround to make the logs readable:

```
curl https://nix-cache.s3.amazonaws.com/log/36j678yd38gf0dylzsyrhpb55i31cgwy-libksane-17.12.3.drv | brotli -d
```
