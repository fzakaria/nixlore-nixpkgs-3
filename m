From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth (bluez) + pulseaudio doesn't support hot swap audio
Date: Sat, 02 May 2020 09:21:05 +0000
Message-ID: <86441.c622924753@nixpkgs.nixlore.dev>
In-Reply-To: <86441@nixpkgs.nixlore.dev>
References: <86441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86441#issuecomment-622924753
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Initial pulsaudio logs
```
May 02 11:10:47 mdedetrich-nixos-laptop systemd[1369]: Starting Sound Service...
May 02 11:10:48 mdedetrich-nixos-laptop systemd[1369]: Started Sound Service.
May 02 11:10:48 mdedetrich-nixos-laptop pulseaudio[1393]: E: [pulseaudio] backend-ofono.c: Failed to register as a handsfree audio agent with ofono: org.freedesktop.DBus>
May 02 11:16:13 mdedetrich-nixos-laptop systemd[1369]: Stopping Sound Service...
May 02 11:16:13 mdedetrich-nixos-laptop systemd[1369]: pulseaudio.service: Succeeded.
May 02 11:16:13 mdedetrich-nixos-laptop systemd[1369]: Stopped Sound Service.
May 02 11:16:13 mdedetrich-nixos-laptop systemd[1369]: Starting Sound Service...
May 02 11:16:13 mdedetrich-nixos-laptop systemd[1369]: Started Sound Service.
May 02 11:16:13 mdedetrich-nixos-laptop pulseaudio[5882]: E: [pulseaudio] backend-ofono.c: Failed to register as a handsfree audio agent with ofono: org.freedesktop.DBus
```
2. After `systemctl --user restart pulseaudio`
```
May 02 11:17:05 mdedetrich-nixos-laptop pulseaudio[6068]: E: [pulseaudio] backend-ofono.c: Failed to register as a handsfree audio agent with ofono: org.freedesktop.DBus>
May 02 11:18:07 mdedetrich-nixos-laptop systemd[1369]: Stopping Sound Service...
May 02 11:18:07 mdedetrich-nixos-laptop systemd[1369]: pulseaudio.service: Succeeded.
May 02 11:18:07 mdedetrich-nixos-laptop systemd[1369]: Stopped Sound Service.
May 02 11:18:07 mdedetrich-nixos-laptop systemd[1369]: Starting Sound Service...
May 02 11:18:07 mdedetrich-nixos-laptop systemd[1369]: Started Sound Service.
```
3. After connecting bluetooth device and doing `systemctl --user daemon-reload; systemctl --user restart pulseaudio`
```
May 02 11:18:33 mdedetrich-nixos-laptop systemd[1369]: Stopping Sound Service...
May 02 11:18:33 mdedetrich-nixos-laptop systemd[1369]: pulseaudio.service: Succeeded.
May 02 11:18:33 mdedetrich-nixos-laptop systemd[1369]: Stopped Sound Service.
May 02 11:18:33 mdedetrich-nixos-laptop systemd[1369]: Starting Sound Service...
May 02 11:18:33 mdedetrich-nixos-laptop systemd[1369]: Started Sound Service.
May 02 11:18:33 mdedetrich-nixos-laptop pulseaudio[6534]: E: [pulseaudio] backend-ofono.c: Failed to register as a handsfree audio agent with ofono: org.freedesktop.DBus>
```

Basically there is nothing special in the logs. When you restart pulseaudio, it just restarts with nothing new. Also nothing occurs in pulseaudio logs when you connect the bluetooth device.
