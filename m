From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hamster does not start
Date: Sun, 23 Jul 2017 12:53:32 +0000
Message-ID: <27498.c317251029@nixpkgs.nixlore.dev>
In-Reply-To: <27498@nixpkgs.nixlore.dev>
References: <27498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27498#issuecomment-317251029
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it now an got missing dbus service (like in the post above). It can be fixed with this config:

```
  services.dbus.packages = with pkgs; [ gnome3.gconf hamster-time-tracker ];
```

UPDATE: Tested on NixOS 17.03.
