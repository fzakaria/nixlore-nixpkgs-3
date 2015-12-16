From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Set `link_power_policy_management` default to "max_performance"
Date: Wed, 16 Dec 2015 23:24:07 +0000
Message-ID: <11767.c165284887@nixpkgs.nixlore.dev>
In-Reply-To: <11767@nixpkgs.nixlore.dev>
References: <11767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11767#issuecomment-165284887
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the `powerManagement` interface stinks and should not be enabled by default, particularly on Sandy Bridge and newer. At least it should not unconditionally include cpufreq as it directly conflicts with the pstate driver.

SCSI link power policy is a small improvement on a laptop, but useless on a desktop. I'm running `powertop --auto-tune` as a boot service (on laptops) and have `powerManagement.enable = false` (on all systems).

Sorry for the semi-related rant. I'm starting to wonder whether cpufreq may actually have contributed to the problems we saw in the other issue.
