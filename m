From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable cgroup accounting
Date: Mon, 19 Aug 2019 14:50:14 +0000
Message-ID: <29095.c522609939@nixpkgs.nixlore.dev>
In-Reply-To: <29095@nixpkgs.nixlore.dev>
References: <29095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29095#issuecomment-522609939
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak Nowadays, this might already be enabled per default half-way:

from my `systemd-system.conf (latest master right now)
```
       DefaultCPUAccounting=, DefaultBlockIOAccounting=, DefaultMemoryAccounting=, DefaultTasksAccounting=,
       DefaultIOAccounting=, DefaultIPAccounting=
           Configure the default resource accounting settings, as configured per-unit by CPUAccounting=,
           BlockIOAccounting=, MemoryAccounting=, TasksAccounting=, IOAccounting= and IPAccounting=. See systemd.resource-
           control(5) for details on the per-unit settings.  DefaultTasksAccounting= defaults to yes,
           DefaultMemoryAccounting= to yes.  DefaultCPUAccounting= defaults to yes if enabling CPU accounting doesn't
           require the CPU controller to be enabled (Linux 4.15+ using the unified hierarchy for resource control),
           otherwise it defaults to no. The other three settings default to no.
```

Are there any recent figures about performance implications when enabling the rest? If Fedora enables it, we could probably do so too.
