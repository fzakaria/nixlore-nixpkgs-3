From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Handle lvm cached volumes properly
Date: Fri, 02 Mar 2018 21:10:08 +0000
Message-ID: <15516.c370053224@nixpkgs.nixlore.dev>
In-Reply-To: <15516@nixpkgs.nixlore.dev>
References: <15516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15516#issuecomment-370053224
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I don't have an “essential for boot” filesystem on a thin volume, my workaround up to now (until I or someone else will have time to look into this better) has been adding `options = [ "nofail" ];` to my `fileSystems."/fubar"`, and running `vgchange -ay` on each boot to bring them up. I guess it'd be possible to add the `vgchange -ay` directly in a systemd service, but I avoided doing it in order to make sure I don't forget to look into this sometime :)
