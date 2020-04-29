From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: removing linux kernel config option gives error: option not set correctly: CGROUP_WRITEBACK (wanted 'n', got 'y')
Date: Wed, 29 Apr 2020 04:43:34 +0000
Message-ID: <83480.c620985530@nixpkgs.nixlore.dev>
In-Reply-To: <83480@nixpkgs.nixlore.dev>
References: <83480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83480#issuecomment-620985530
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi Rouven, Rouven Czerwinski <notifications@github.com> writes:
> can't be deselected? why is it an option then?

These are often used to enable features when other features are selected which should not be user configurable. The option is defined in `init/Kconfig` like this:
```
config CGROUP_WRITEBACK
    bool
    depends on MEMCG && BLK_CGROUP
    default y
```
The `bool` is missing a configuration name here, thats why it is not user configurable. As for why, this should be asked upstream. Configurable would look like this:
```
config CGROUP_WRITEBACK
    bool "Group writeback support"
    depends on MEMCG && BLK_CGROUP
    default y
```
> It seems like the nilfs2 crash might be caused by a kernel change related to CGROUP_WRITEBACK so I'd like to try disabling that option and see if nilfs2 stops crashing. It doesn't make sense to me that the kernel has options that are actually no options (with only one possible value). or do you mean that I need to deselect both MEMCG and BLK_CGROUP?
> BLK_CGROUP depends on BLOCK and is n by default MEMCG does not seem to have default value actually the error message said that CGROUP_WRITEBACK was y how do I achieve to have it set to n? This is the first time I am looking into kernel options so I welcome any help. Thanks Tomas

This means that you need to deselect one of the dependencies to disable `CGROUP_WRITEBACK`. So either `CGROUPS`, `MEMCG` or  `BLK_CGROUP`.
