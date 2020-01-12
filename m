From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sun, 12 Jan 2020 18:10:56 +0000
Message-ID: <63720.c573441399@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-573441399
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diamondburned You can use a combination of `nix.buildMachines` and `nixpkgs.localSystem.system = "aarch64-linux"` to solve this.  

You can set your Pi up to be a remote builder for `aarch64-linux` builds with the following configuration on the NixOps machine you're deploying from. Something like this:
```nix
nix.buildMachines = [
  {
    hostName = "10.0.0.2"; # IP or hostname of your Pi here
    sshUser = "root";
    sshKey = "${builtins.getEnv("HOME")}/.ssh/id_rsa";
    systems = [ "aarch64-linux" ];
    maxJobs = 4;
  }
];
```

You'll first need to SSH as the `root` user on your NixOps host to your Pi with the private key to accept the fingerprint (or disable hostkey checking in your `root` user's `~/.ssh/config`):
```
sudo ssh -i ~/.ssh/id_rsa root@10.0.0.2
```

Then, as shown in that example config I provided above, set `nixpkgs.localSystem.system = "aarch64-linux"` for the Pi deployment.

~Supposedly this should be enough... however, I also have to pass `--option system aarch64-linux` on the command line when deploying to force this :(~
Just tried without `--option system aarch64-linux` and it worked 🎉 Not sure what's changed on my system, as I used to have to do that for it to work, but looks good now 🤷‍♂
