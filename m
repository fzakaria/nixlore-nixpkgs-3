From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Set `link_power_policy_management` default to "max_performance"
Date: Sun, 20 Dec 2015 03:30:54 +0000
Message-ID: <11767.c166059840@nixpkgs.nixlore.dev>
In-Reply-To: <11767@nixpkgs.nixlore.dev>
References: <11767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11767#issuecomment-166059840
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I just discovered this service after noticing my kernel's (different) default CPU frequency governor was being happily ignored...

> @mbakke: IMO the powerManagement interface stinks

:clap: 

> and should not be enabled by default, particularly on Sandy Bridge and newer. At least it should not unconditionally include cpufreq as it directly conflicts with the pstate driver.

It shouldn't run at all. Not by default.

Whether it should even exist in its current form is debatable.

Whether NixOS, by default, silently overrides _both kernel defaults and explicit configuration_ really isn't – orthogonal kernel bugs aside.
