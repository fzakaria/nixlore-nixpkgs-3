From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Set `link_power_policy_management` default to "max_performance"
Date: Thu, 17 Dec 2015 10:26:16 +0000
Message-ID: <11767.c165411338@nixpkgs.nixlore.dev>
In-Reply-To: <11767@nixpkgs.nixlore.dev>
References: <11767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11767#issuecomment-165411338
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the solution might be to not set both `cpuFreqGovernor` and `scsiLinkPolicy` by default at all. We can't deduce proper governor anyway (for me, for instance, as a Haswell user) and `scsiLinkPolicy` can cause problems, too. Other things in `powerManagement` (and those too if set explicitly) are useful and enabled-by-default behavior is good IMHO, if not for those defaults.

On the side note, we also have `tlp` service for dynamically setting power management options on ACPI events.
