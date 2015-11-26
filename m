From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: reenable tests, allow override of configureFlags
Date: Thu, 26 Nov 2015 08:45:44 +0000
Message-ID: <11155.c159849417@nixpkgs.nixlore.dev>
In-Reply-To: <11155@nixpkgs.nixlore.dev>
References: <11155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11155#issuecomment-159849417
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar the unmodified fpath of zsh already contains

```
/nix/store/vy7b2khsdy3lgnxvriviz7y7mcl5zfp2-zsh-5.1.1/share/zsh/site-functions
/nix/store/vy7b2khsdy3lgnxvriviz7y7mcl5zfp2-zsh-5.1.1/share/zsh/5.1.1/functions
```

imho that is because of nixs build script setting --prefix. And that is a good thing to keep because all of zshs bundled site-functions live there.

I agree that @spwhitt's solution is superior to mine in regards to adding the profiles to fpath,
but it is missing the '/share/zsh/site-functions' in pathsToLink.

By adding the path to be linked we enable system packages to share their zshs site functions.
For me this right now contains:

```
% ls /run/current-system/sw/share/zsh/site-functions/
_bootctl      _loginctl                  _sd_machines     _systemd          _systemd-nspawn
_busctl       _machinectl                _sd_outputmodes  _systemd-analyze  _systemd-run
_coredumpctl  _pass                      _sd_unit_files   _systemd-delta    _systemd-tmpfiles
_journalctl   _sd_hosts_or_user_at_host  _systemctl       _systemd-inhibit  _udevadm
```

One thing that's bad with this approach is that it might cause conflicts whenever the same packages that publishes to /share/zsh/site-functions because of beeing installed as systemPackage might be installed in another version through ones profile.

Maybe we could refactor all the packages that share to site-functions to share into their own hashed subdir of /share/zsh/site-functions and change the fpath to include "globbed" subdirs of beforementioned path?

/edit
o.O but then the conflicts might come up in zsh loading the same functions again

/edit 2
So maybe the solution is to put '/share/zsh/site-functions' to the example of pathsTolInk option to let users know of the existence of that hidden "gem". What do you think?
