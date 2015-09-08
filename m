From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Handling lid events
Date: Tue, 08 Sep 2015 15:26:26 +0000
Message-ID: <9725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9725
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing the thoughts at https://github.com/NixOS/nixpkgs/pull/9642.

We have the option `services.acpid.lidEventCommands` (https://nixos.org/nixos/manual/ch-options.html#opt-services.acpid.lidEventCommands).
And by default, systemd handles the lid, too.

An idea is to create an option `standbyOnLidClose`, default `true`, that can change the way systemd behaves. Related is the power button.
Not sure where it should go. `systemd.` or `hardware.`?

As a reference, here is the a snippet how to implement it:

``` nix
      ${optionalString cfg.displayManager.desktopManagerHandlesLidAndPower ''
        # Stop systemd from handling the power button and lid switch,
        # since presumably the desktop environment will handle these.
        if [ -z "$_INHIBITION_LOCK_TAKEN" ]; then
          export _INHIBITION_LOCK_TAKEN=1
          if ! ${config.systemd.package}/bin/loginctl show-session $XDG_SESSION_ID | grep -q '^RemoteHost='; then
            exec ${config.systemd.package}/bin/systemd-inhibit --what=handle-lid-switch:handle-power-key --why="Desktop environment handles power events" "$0" "$sessionType"
          fi
        fi

      ''}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9725
