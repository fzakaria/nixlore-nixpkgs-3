From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-vconsole-setup: remove workaround
Date: Thu, 21 Sep 2017 11:34:58 +0000
Message-ID: <29576.c331130550@nixpkgs.nixlore.dev>
In-Reply-To: <29576@nixpkgs.nixlore.dev>
References: <29576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29576#issuecomment-331130550
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need to worry about the warning? `GIO_UNIMAP failed while trying to read unicode mappings: Cannot allocate memory`

```
sudo systemctl status systemd-vconsole-setup.service
● systemd-vconsole-setup.service - Setup Virtual Console
   Loaded: loaded (/nix/store/larlcai59jzigbg0m287amrsxn3z74fl-systemd-234/example/systemd/system/systemd-vconsole-setup.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/sck3yfwz5c3c6nc3ic60mac3kczkccvy-system-units/systemd-vconsole-setup.service.d
           └─overrides.conf
   Active: inactive (dead) since Thu 2017-09-21 12:33:35 BST; 19s ago
     Docs: man:systemd-vconsole-setup.service(8)
           man:vconsole.conf(5)
  Process: 7974 ExecStart=/nix/store/larlcai59jzigbg0m287amrsxn3z74fl-systemd-234/lib/systemd/systemd-vconsole-setup (code=exited, status=0/SUCCESS)
 Main PID: 7974 (code=exited, status=0/SUCCESS)
      CPU: 58ms
Sep 21 12:33:35 turingmachine systemd[1]: Starting Setup Virtual Console...
Sep 21 12:33:35 turingmachine systemd-vconsole-setup[7974]: GIO_UNIMAP failed while trying to read unicode mappings: Cannot allocate memory
Sep 21 12:33:35 turingmachine systemd[1]: Started Setup Virtual Console.
```
