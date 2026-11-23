From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.12.3 -> 2.13.1
Date: Mon, 23 Nov 2026 17:38:49 +0000
Message-ID: <590575.c7108965304@nixpkgs.nixlore.dev>
In-Reply-To: <590575@nixpkgs.nixlore.dev>
References: <590575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590575#issuecomment-7108965304
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123173849.eGfSyldXjeHAjbRRPeGLTqD5a_Nzb5xUBoHqbiz90UY@z>

> Thanks for preparing the update. Do we really want to enable both IPMI plugins by default on Linux? I think only the new go based plugin should be shipped by default and FreeIPMI an optional fallback. I haven't checked the logs when running this config yet. Currently running a `nixpkgs-review`.

I just followed the upstream build flags, to be as little opinionated as possible. I assume upstream has a reason to build both.

> The aarch64 test failed on my builder in the `nixpkgs-review`. The guest ssh backdoor didn't come up. Not related to the package update.

What build flags did you use? It builds with:

```nix
pkgs.netdata.override {
  withCloudUi = false;
  withCups = true;
  withDBengine = false;
  withDebug = false;
  withDem = false;
  withFreeIpmi = false;
  withIpmi = false;
  withLibbacktrace = false;
  withML = false;
  withNdMcp = false;
  withNdsudo = true;
  withNetfilter = false;
  withNetflow = false;
  withNetworkViewer = false;
  withOtel = false;
  withSystemdJournal = false;
}
```

**Edit**: just noticed the build logs. I'll take a look
