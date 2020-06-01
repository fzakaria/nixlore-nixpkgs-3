From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make journald restart unconditionally when it crashes
Date: Mon, 01 Jun 2020 21:32:13 +0000
Message-ID: <72510.c637118407@nixpkgs.nixlore.dev>
In-Reply-To: <72510@nixpkgs.nixlore.dev>
References: <72510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72510#issuecomment-637118407
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As upstream replied in https://github.com/systemd/systemd/issues/13922#issuecomment-549163561, we shouldn't change StartLimitIntervalSec:

> If journald keeps restarting in a busy loop, then we should eventually give up. There's no value in consuming all CPU with constant restarting, if it never works.
> 
> so, I am strongly against dropping the start limit. If anything we might consider bumping it a bit, but quite frankly I am not sure this is worth it, given that your example is synthetic and memory pressure won't trigger this at all...

If you want something like this, it should be part of your configuration, but we shouldn't add it to NixOS.
