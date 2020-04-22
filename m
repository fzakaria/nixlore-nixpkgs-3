From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild causes sudo to be required to adjust screen brightness
Date: Wed, 22 Apr 2020 12:23:33 +0000
Message-ID: <14168.c617746656@nixpkgs.nixlore.dev>
In-Reply-To: <14168@nixpkgs.nixlore.dev>
References: <14168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-617746656
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi all I get this problem on 20.03, the backlight worked on 19.09 and after `nixos-rebuild upgrade` it stopped working.
> 
> ```shell
> > sudo light -v 3 -A 10                                                                                                         
> helpers.c:21: Error: could not open '/etc/light/targets/sysfs/backlight/auto/minimum' for reading
> helpers.c:21: Error: Verify it exists with the right permissions
> ```
> 
> OR
> 
> ```shell
> > echo "200" | sudo tee /sys/class/backlight/intel_backlight/brightness
> ```

So you mean when you rebuild-ed on that one occasion adjusting screen brightness wouldn't work, and after a reboot it went away? Was this a rebuild from 19.09 -> 20.03?
What was the nixos-version of the system generation before the rebuild?
Lastly, this was in GNOME (it's not mentioned in your comment) and you mentioned a `light` command, I'm not sure how that has anything to do with GNOME. Was adjusting the brightness not working in the brightness slider in the shell?

> It is strange that I also noticed my username not showing up on gdm, instead I have a username box. I wonder if this might be just a group missing for my user. Any thoughts? Is this related?

There must be some sort of issue with accountsservice and GDM.
Perhaps you could open a separate bug for this?
