From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP fwupd: 1.0.5 -> 1.1.0
Date: Tue, 01 May 2018 11:47:55 +0000
Message-ID: <39792.c385653847@nixpkgs.nixlore.dev>
In-Reply-To: <39792@nixpkgs.nixlore.dev>
References: <39792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39792#issuecomment-385653847
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the [changelog](https://github.com/hughsie/fwupd/blob/1.7.0/NEWS#L1-L47), the only thing that caught my eye were bash completions, but they use an [exact path](https://github.com/hughsie/fwupd/blob/1.0.7/data/bash-completion/meson.build#L4) so it works for us. Upstream should probably switch to something like the following, as per https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/.

```meson
bash_completion_dep = dependency('bash_completion')
completionsdir = bash_completion_dep.get_pkgconfig_variable(
  'completionsdir',
  define_variable: [ 'prefix', prefix ],
)
```

@Mic92 I do not think that is #38991, the packages are built in sandbox so there should be no conflict with system archive. I have always seen the warning when setting `LC_ALL`.

@Moredread Regarding `/etc/os-release`, that should be reported upstream, it was already fixed once (by skipping the test IIRC).

Could you add a comment saying that `/etc/fwupd/uefi.conf` is created manually in the NixOS module, next to `filesInstalledToEtc`, so that we have the mismatch documented?

@GrahamcOfBorg test fwupd
