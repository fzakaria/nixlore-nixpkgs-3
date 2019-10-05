From: "casidiablo" <casidiablo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Volume control with media keys not working for regular user account.
Date: Sat, 05 Oct 2019 23:54:04 +0000
Message-ID: <24297.c538698801@nixpkgs.nixlore.dev>
In-Reply-To: <24297@nixpkgs.nixlore.dev>
References: <24297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24297#issuecomment-538698801
X-GitHub-Login: casidiablo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit the same wall as you. This is how I solved it:

```nix
  services.actkbd = {
    enable = true;
    bindings = [
      { keys = [ 113 ]; events = [ "key" ]; command = "/run/current-system/sw/bin/runuser -l YOUR_USER -c 'amixer -q set Master toggle'"; }
      { keys = [ 114 ]; events = [ "key" ]; command = "/run/current-system/sw/bin/runuser -l YOUR_USER -c 'amixer -q set Master 5%- unmute'"; }
      { keys = [ 115 ]; events = [ "key" ]; command = "/run/current-system/sw/bin/runuser -l YOUR_USER -c 'amixer -q set Master 5%+ unmute'"; }
    ];
  };
```

i.e. force those commands to run as the user you specify. Also, remove the `sound.mediaKeys.enable = true` statement, as it will add more keybindings automatically for you which would be redundant
