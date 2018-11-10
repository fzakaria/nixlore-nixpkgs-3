From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container with privateNetwork fails to start if name is too long
Date: Sat, 10 Nov 2018 19:32:12 +0000
Message-ID: <38509.c437613742@nixpkgs.nixlore.dev>
In-Reply-To: <38509@nixpkgs.nixlore.dev>
References: <38509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-437613742
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I misread the main issue description - sorry.

I'm still not very convinced we should simply fail on `privateNetwork = true`, because some (mostly internal) network interface names would be too long.

Can't we just adapt the documentation, documenting how interface names of containers with longer names will be shortened, and shorten it like systemd would?

This will only change interface names of containers which are currently broken anyhow, and would stop people from bumping into this.

As for the duplicates problem: How does nspawn handle this, if we let it generate interface names?
