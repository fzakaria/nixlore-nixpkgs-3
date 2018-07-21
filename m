From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support user-data in minimal ISO image (Was: Add cloud-init service to minimal ISO)
Date: Sat, 21 Jul 2018 18:15:53 +0000
Message-ID: <39076.c406814035@nixpkgs.nixlore.dev>
In-Reply-To: <39076@nixpkgs.nixlore.dev>
References: <39076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39076#issuecomment-406814035
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did anyone already look into [Ignition](https://coreos.com/ignition/docs/latest/what-is-ignition.html)?
- Developed/maintained by [CoreOS](https://coreos.com/)
- Comes as a [single Go binary](https://github.com/coreos/ignition/releases)
- Works with `user-data` provided configurations, but also supports [other platforms/mechanism](https://coreos.com/ignition/docs/latest/supported-platforms.html)
- [Designed](https://coreos.com/ignition/docs/latest/rationale.html) to be a declarative provisioning tool, not a configuration/execution tool like cloud-init

In general it seems to be designed quite well (having learnt from the issues of cloud-init), comes with a [proper specification](https://coreos.com/ignition/docs/latest/configuration-v2_2.html) which is used to validate and provide helpful error context.
