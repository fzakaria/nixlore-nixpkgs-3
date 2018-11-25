From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sound doesn't work properly: subwoofer not recognized
Date: Sun, 25 Nov 2018 18:23:24 +0000
Message-ID: <51037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51037
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I just got a Lenovo Yoga C930. (Not the Yoga Book, but the laptop.) It's known for its excellent sound system, which works very well on Windows, but seems to be broken on NixOS. I think it's that the subwoofer just isn't being recognized. Sound plays fine out of the front speaker, from what I can tell, but not the bottom speaker. There's virtually no bass response, and it sounds really flat and tinny. 

Here's what I've tried so far: 
 - Tweaking what is possible to tweak in GNOME. 
 - Running `pavucontrol`. No useful options here. 
 - Unmuting everything in `alsamixer`. Unmuting only some things in `alsamixer.`
 - Running `hdajackretask`, from the `alsaTools` package. It seems to correctly recognize that there are some unassigned pins, and even gives me the option of assigning them to bass outputs. But when I click "apply now" or "apply boot options," the scripts fail by saying they can't find tools like `mv` or `tee`. I can run the scripts it generates manually, but then the changes don't really seem to take effect. 
 - Following the instructions [from the ALSA page on the wiki](https://nixos.wiki/wiki/ALSA), and trying all kinds of different options 
 - All of the above, and also restarting alsa / snd_hda / pulseaudio all manually. 

### Steps to reproduce
Try to play sound on a Lenovo Yoga C930 running NixOS. Notice that the sound quality is terrible.

Any direction here would be much appreciated. I'm at my wits' end trying to get this to work. 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 19.03pre159472.80738ed9dc0 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(jon): `"nixos"`
 - channels(root): `"nixos-19.03pre159472.80738ed9dc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## More technical details

[I posted about this recently on Stack Overflow, but with no solution in sight.](https://unix.stackexchange.com/questions/482885/how-can-i-get-my-laptops-internal-speakers-to-work-correctly-on-nixos/483598?noredirect=1#comment886645_483598). 

Also, [here is a copy of the result of alsa-info.sh](http://www.alsa-project.org/db/?f=596b5dcb8c2e95ef4cd64b800f1be1a082a7d4f6). 

[Here is my configuration.nix](https://github.com/JonathanReeve/dotfiles/blob/gnome3/dotfiles/configuration.nix)

and the relevant lines: 

```
  # Enable sound.
  sound.enable = true;
  hardware.pulseaudio.enable = true;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51037
