From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexchat: 2.12.4 -> 2.14.2
Date: Fri, 30 Aug 2019 15:48:51 +0000
Message-ID: <67714.r282112917@nixpkgs.nixlore.dev>
In-Reply-To: <67714@nixpkgs.nixlore.dev>
References: <67714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67714#pullrequestreview-282112917
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I just noticed that 2.14.2 always dumps core when I close it:

```
# /run/current-system/sw/bin/hexchat -d $HOME/.config/hexchats/full
Fatal Python error: PyInterpreterState_Delete: remaining subinterpreters

zsh: abort (core dumped)  /run/current-system/sw/bin/hexchat -d $HOME/.config/hexchats/full
```

Upstream bug is https://github.com/hexchat/hexchat/issues/2237 but maybe this is just something users have to live with until it's fixed upstream?
