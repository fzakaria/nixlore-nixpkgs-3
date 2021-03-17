From: "Aptrug" <Aptrug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM nodelay option
Date: Wed, 17 Mar 2021 10:27:14 +0000
Message-ID: <65551.c800970073@nixpkgs.nixlore.dev>
In-Reply-To: <65551@nixpkgs.nixlore.dev>
References: <65551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65551#issuecomment-800970073
X-GitHub-Login: Aptrug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Alkeryn I should have mentionned that I already tried that option — I added `security.pam.services.su.nodelay = true;`  to `/etc/nixos/configuration.nix` and it doesn't seem to have any effect (Yes, I did reboot), and just to be sure I just added the whole output of `find /etc/pam.d/ -type l -printf 'security.pam.services.%f.nodelay = true;\n'` to `/etc/nixos/configuration.nix` and yet `su` still has a delay when entering the wrong password (unlike sudo).
I'm asking because I don't know whether this is an issue on its own or I'm doing something wrong.
