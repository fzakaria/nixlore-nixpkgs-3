From: "kamidon" <kamidon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB redirection not working in gnome-boxes, missing PolicyKit file from spice-gtk?
Date: Thu, 19 Apr 2018 03:17:11 +0000
Message-ID: <39129.c382597131@nixpkgs.nixlore.dev>
In-Reply-To: <39129@nixpkgs.nixlore.dev>
References: <39129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39129#issuecomment-382597131
X-GitHub-Login: kamidon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick response @jtojnar! I did have `security.polkit.enable = true;` and I *thought* I had tried adding `spice-gtk` directly to `systemPackages` and that it hadn't worked. But, I must have done it while there was still some other problem in my override because when I added it directly to `systemPackages` now the file was symlinked into `/run/current-system/sw/share/polkit-1/actions`. Thanks for prompting me to try again.

As soon as I have enough time I'll try adding `spice-gtk` to `gnome-box`'s `propagatedUserEnvPkgs` and if that works I'll post a PR with a patch with those changes.
