From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding a systemd user service for Emacs in NixOS
Date: Sat, 11 Jun 2016 14:49:07 +0000
Message-ID: <15807.c225367162@nixpkgs.nixlore.dev>
In-Reply-To: <15807@nixpkgs.nixlore.dev>
References: <15807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15807#issuecomment-225367162
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a great idea to me. Those versions look quite similar to mine.
1. I build my emacs with GTK3 enabled. So there would obviously need to be a `services.emacs.package` config option.
2. Would there be a configuration option for the list of Melpa packages, or would this be handled using `emacsWithPackages` and the `services.emacs.package` option?
3. Re: Tikon's config. Having `wantedBy = [ "default.target" ];` will result in starting emacs for every user who logs in.
   
   For a general NixOS module it would be best to leave `wantedBy` empty and let the user enable the service with `systemctl --user enable emacs` (or adding a symlink in `~/.config/systemd/user`).
4. Re: Damien's config, You probably already know, but setting the `PHARO_VM` variable could be achieved by putting this in your configuration:
   
   ```
   environment.variables.PHARO_VM = "${pkgs.pharo-vm}/bin/pharo-vm-nox";
   ```
   
   Other variables such as `LOCATE_PATH` should already be taken care of by sourcing `${config.system.build.setEnvironment}`.
5. I note that systemd socket activation for Emacs server was implemented in April and should appear in Emacs 25.2.
