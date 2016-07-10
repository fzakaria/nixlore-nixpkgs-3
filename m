From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?restartIfChanged_doesn=E2=80=99t_seem_to_work_for_user_services?=
Date: Sun, 10 Jul 2016 23:23:54 +0000
Message-ID: <16851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16851
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e.g. for the following user service file:

``` nix
      systemd.user = {
        services.pulseaudio = {
          description = "PulseAudio Server";
          # NixOS doesn't support "Also" so we bring it in manually
          wantedBy = [ "default.target" ];
          serviceConfig = {
            Type = "notify";
            ExecStart = binaryNoDaemon;
            Restart = "on-failure";
          };
          restartIfChanged = true;
        };
```

I would expect `journalctl --user -f` to output that `pulseaudio.service` was restarted if I change anything in the pulseaudio derivation, which it doesn’t. Neither does `sudo journalctl -f`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16851
