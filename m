From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autojump: rework
Date: Fri, 01 Jun 2018 09:43:20 +0000
Message-ID: <40725.c393829992@nixpkgs.nixlore.dev>
In-Reply-To: <40725@nixpkgs.nixlore.dev>
References: <40725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40725#issuecomment-393829992
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until now the recommended way of activating `autojump` on NixOS was the following:

```
if type "autojump-share" > /dev/null; then
  source "$(autojump-share)"/autojump.zsh > /dev/null
fi
```

This PR removes the `autojump-share` script (which was there to dynamically get location of `$out/share`). Is there a replacement?
