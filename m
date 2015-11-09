From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tlp: No batteries detected.
Date: Mon, 09 Nov 2015 14:36:31 +0000
Message-ID: <10923.c155080329@nixpkgs.nixlore.dev>
In-Reply-To: <10923@nixpkgs.nixlore.dev>
References: <10923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10923#issuecomment-155080329
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With no battery detected:

```
$ ls /sys/class/power_supply/
ADP1
```

With battery detected:

```
$ ls /sys/class/power_supply/
ADP1  BAT0
$ ls /sys/class/power_supply/BAT0/
alarm        charge_full_design  current_now  manufacturer  present    technology  uevent
capacity     charge_now          cycle_count  model_name    status     temp        voltage_min_design
charge_full  current_avg         device       power         subsystem  type        voltage_now
```

Nothing called `energy_now` here.

I never experienced the bug before I installed tlp a few hours ago.
