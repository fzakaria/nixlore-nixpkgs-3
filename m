From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sound doesn't work properly: subwoofer not recognized
Date: Mon, 26 Nov 2018 15:15:04 +0000
Message-ID: <51037.c441674016@nixpkgs.nixlore.dev>
In-Reply-To: <51037@nixpkgs.nixlore.dev>
References: <51037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51037#issuecomment-441674016
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep. I do have it. I'm guessing `hdajackretask` has something hard-coded somewhere to a path like `/usr/bin/tee` that doesn't exist on nix, and/or a way to spawn external commands that isn't sensitive to symlinks. 

The script is just a bunch of lines that look like this: 

```
echo "0x12 0x411111f0" | tee /sys/class/sound/hwC0D0/user_pin_configs 2>>/tmp/hda-jack-retask-KJRUSZ/errors.log
echo "0x13 0x40000000" | tee /sys/class/sound/hwC0D0/user_pin_configs 2>>/tmp/hda-jack-retask-KJRUSZ/errors.log
```

And of course, the script runs fine if I run it manually. 

In the meantime, though, if anyone has an idea of how to reassign these pins manually, it'd be much appreciated.
