From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mycroft: init at 0.9.19 [WIP]
Date: Sun, 04 Mar 2018 13:29:24 +0000
Message-ID: <36248.c370229468@nixpkgs.nixlore.dev>
In-Reply-To: <36248@nixpkgs.nixlore.dev>
References: <36248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36248#issuecomment-370229468
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   true. What's the purpose of having two "enable" options, then?

It gives you access to the systemd units so you can do this:

``` shell
systemctl --user start mycroft.target
```

It seems a little heavy-handed to enable it for ALL users.
