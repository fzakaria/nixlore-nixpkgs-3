From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [WIP] Add: dunst service
Date: Thu, 23 Jun 2016 16:43:21 +0000
Message-ID: <11167.c228109856@nixpkgs.nixlore.dev>
In-Reply-To: <11167@nixpkgs.nixlore.dev>
References: <11167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11167#issuecomment-228109856
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So here we go.

The failure @bendlas reported was indeed caused by this PR, it was the descriptions where the markup was wrong. I simply removed the descriptions (they should be added later, as soon as this is working).

---

What's working by now: dunst gets started by systemd. Anyways, `systemctl status dunst` says that the service is dead (killed by SIGSEGV) but `notify-send hello` still works.

dunst does not find the configuration file written via the config, though.

For people testing this: Put this in your `configuration.nix`:

``` nix
  services.dunst = {
    enable = true;

    global = {
      transparency = 50;
      padding = 18;
      horizontalPadding = 18;
    };
    frame = {
      width = 8;
      color = ''#FF0000'';
    };
  };
```

Dunst should then put the notifications on the right side of the screen and they should be styled rather ugly. The default config shows the notifications on the left side in light blue (when sending `notify-send hello` for example).

---

Here is **help wanted** ... I don't know why dunst does not find the configuration file and I really do not know why systemd reports it crashed when it is actually running.
