From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to cgroupsv2
Date: Tue, 17 Nov 2020 20:50:57 +0000
Message-ID: <73800.c729206223@nixpkgs.nixlore.dev>
In-Reply-To: <73800@nixpkgs.nixlore.dev>
References: <73800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73800#issuecomment-729206223
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is mature enough for now. I'll draft a PR :-)

Other distros already switched to the unified cgroup hierarchy, and people who want to keep using docker can add a `systemd.unified_cgroup_hierarchy=0` to their cmdline, like [documented for Fedora etc](https://fedoramagazine.org/docker-and-fedora-32/).

We should switch to this in unstable soon-ish, so potential issues can be sorted out in unstable, and it gets less stressful for the 21.03 release.

It'd be nice if we could also sort out https://github.com/NixOS/nixpkgs/issues/77925, so using other container runtimes gets simpler.
