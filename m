From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Wed, 11 Feb 2026 22:22:38 +0000
Message-ID: <26722.c3887554229@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-3887554229
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I have the same problem.

I have LUKS enabled and Limine enabled with secureboot, and I have LUKS with TPM2 Unlock on PCR7. Before I set up TPM2, I at least still got the boot screen (after entering the password, where Plymouth wasn't working), but after setting up TPM2 Unlock, I no longer get the Plymouth boot screen at all. LUKS is unlocked with TPM2 + PCR7 + password.

Journalctl
```
[b1ack3ye@Black-PC:~]$ sudo journalctl -b | grep plymouth
Feb 11 23:08:50 Black-PC systemd[1]: Received SIGRTMIN+20 from PID 228 (plymouthd).
Feb 11 23:08:50 Black-PC systemd[1]: Received SIGRTMIN+20 from PID 228 (plymouthd).
Feb 11 23:08:50 Black-PC systemd[1]: Dispatch Password Requests to Console Directory Watch was skipped because of an unmet condition check (ConditionPathExists=!/run/plymouth/pid).
Feb 11 23:09:06 Black-PC systemd[1]: systemd-ask-password-plymouth.service: Deactivated successfully.
Feb 11 23:09:06 Black-PC systemd[1]: Dispatch Password Requests to Console Directory Watch was skipped because of an unmet condition check (ConditionPathExists=!/run/plymouth/pid).
Feb 11 23:09:06 Black-PC systemd[1]: plymouth-switch-root.service: Deactivated successfully.
Feb 11 23:09:07 Black-PC systemd[1]: Received SIGRTMIN+20 from PID 228 (plymouthd).
Feb 11 23:09:07 Black-PC systemd[1]: Received SIGRTMIN+21 from PID 228 (plymouthd).
```

config
```
	boot =
	{
		# Den neuesten Kernel benutzen
		kernelPackages = pkgs.linuxPackages_latest;

		kernelParams =
		[
			# Hilft dabei Strom zu sparen
			"rcutree.enable_rcu_lazy=1"

			# Silent Boot
			"quiet"
			"udev.log_level=3"
			"systemd.show_status=auto"
		];

		# Silent Boot
		consoleLogLevel = 3;
		initrd.verbose = false;
		kernel.sysctl =
		{
			"kernel.printk" = "3 3 3 3";
		};

		# NVIDIA Modules beim Start laden
		initrd.kernelModules =
		[
			"nvidia"
			"nvidia_modeset"
			"nvidia_uvm"
			"nvidia_drm"
		];

		# TPM2 Support
		initrd.systemd.tpm2.enable = true;
		initrd.systemd.enable = true;

		# Limine
		loader =
		{
			# ? Fass ich lieber nicht an
			efi.canTouchEfiVariables = true;

			# 1 Sekunde Timeout, damit noch die Taste gedrückt werden kann für Limine
			timeout = 1;

			limine =
			{
				enable = true;

				# Die letzen 10 Generationen behalten, sonst wird es zu voll!
				maxGenerations = 10;

				# Secure Boot
				secureBoot.enable = true;

				# Das UI überpringen
				# Kann umgangen werden, wenn i-eine Taste gedrückt gehalten wird
				extraConfig = "quiet: yes";

				# Den Style anpassen
				style =
				{
					# Auf den Hauptmonitor anpassen
					interface.resolution = "2560x1440";
				};
			};
		};

		# Plymouth aktivieren
		plymouth.enable = true;
	};

```
