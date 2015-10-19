From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] systemd[1]: Failed to load default target: No such file or directory
Date: Mon, 19 Oct 2015 09:21:26 +0000
Message-ID: <10473.c149155466@nixpkgs.nixlore.dev>
In-Reply-To: <10473@nixpkgs.nixlore.dev>
References: <10473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10473#issuecomment-149155466
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was being dumb. I forgot I still had the remains of a previous GNU/Linux distribution installation on the partition I was installing NixOS on. I presume this error was because of a conflict between these two installations because I just reformatted the partition to clean it out, and did a re-install of NixOS and now it _does_ work and boot as expected. Sorry for the noise. :\

---

Small question: NixOS boots into what looks like slim automatically, and saying "root" with an empty password here does not seem to let me login. (NixOS never asked me to set a password for the root user as it says it would at step 11 here: https://nixos.org/nixos/manual/). Also, in my `/etc/nixos/configuration.nix`, I set a user "u", but didn't do `passwd` with it yet to set a password for the user, so I assume the default would be an empty password? Asking because putting "u" for the username, and an empty password for it does not work either. So how do I set the passwords, or otherwise login somehow, if anyone knows?
