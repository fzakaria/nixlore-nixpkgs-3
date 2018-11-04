From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade to Ceph 13
Date: Sun, 04 Nov 2018 16:30:29 +0000
Message-ID: <42830.c435684031@nixpkgs.nixlore.dev>
In-Reply-To: <42830@nixpkgs.nixlore.dev>
References: <42830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42830#issuecomment-435684031
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably also relevant: Ceph `master` added an option

```
option(WITH_SYSTEM_NPM "Assume that dashboard build tools already installed through packages" OFF)
```

for the purpose of building the dashboard on FreeBSD, where npm Internet access isn't allowed during the build, like for us.

https://github.com/ceph/ceph/pull/22562/files

I've also taken a quick look at current Gentoo and Arch, both disable the dashboard for this reason.
