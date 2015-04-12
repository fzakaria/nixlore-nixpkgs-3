From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Programs run via systemd [user] services see substantially different environment
Date: Sun, 12 Apr 2015 00:05:42 +0000
Message-ID: <7329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7329
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A particular manifestation of this is that when emacs is launched in daemon mode, use of TRAMP mode to edit local files as root will fail, because emacs can see the `su`/`sudo` programs. A service description that generates this problem is

```
  systemd.user.services = {
    emacs = {
      description = "Emacs: the extensible, self-documenting text editor";
      environment = {
        GTK_DATA_PREFIX = config.system.path;
        SSH_AUTH_SOCK = "%t/ssh-agent";
        GTK_PATH = "${config.system.path}/lib/gtk-3.0:${config.system.path}/lib/gtk-2.0";
      };
      serviceConfig = {
        Type = "forking";
        ExecStart = "${pkgs.emacs}/bin/emacs --daemon";
        ExecStop = "${pkgs.emacs}/bin/emacsclient --eval (kill-emacs)";
        Restart = "always";
      };
      wantedBy = [ "default.target" ];
    };
};
systemd.services.emacs.enable = true;
```

after activating this service with `systemctl --user daemon-reload; systemctl --user restart emacs`,
we can inspect the path with `emacsclient --eval exec-path`. Note that it includes the direct dependencies of emacs, and does not include components like `/run/current-system/sw/bin` or `/var/setuid-wrappers` (which is where `sudo` lives). Also note that when emacs (daemon or otherwise) is launched after logging in, this issue does not occur, as the path will have been inherited from the login shell.

I grepped around in nixpkgs to find out where those path components are normally added, and then came up with this service description. Only the `ExecStart` line is different.

```
  systemd.user.services = {
    emacs = {
      description = "Emacs: the extensible, self-documenting text editor";
      environment = {
        GTK_DATA_PREFIX = config.system.path;
        SSH_AUTH_SOCK = "%t/ssh-agent";
        GTK_PATH = "${config.system.path}/lib/gtk-3.0:${config.system.path}/lib/gtk-2.0";
      };
      serviceConfig = {
        Type = "forking";
        ExecStart = "${pkgs.bash}/bin/bash -c 'source ${config.system.build.setEnvironment}; exec emacs --daemon'";
        ExecStop = "${pkgs.emacs}/bin/emacsclient --eval (kill-emacs)";
        Restart = "always";
      };
      wantedBy = [ "default.target" ];
    };
};
systemd.services.emacs.enable = true;
```

which works. However, I think cases like this could be much better supported (though I'm not sure how). Also, note that this does not address more advanced cases which I expect to run into in the future, like giving the emacs daemon access to a nix-shell environment (e.g. to provide compilation feedback on a project).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7329
