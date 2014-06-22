From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nagios module update
Date: Sun, 22 Jun 2014 05:25:49 +0000
Message-ID: <3010.c46772927@nixpkgs.nixlore.dev>
In-Reply-To: <3010@nixpkgs.nixlore.dev>
References: <3010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3010#issuecomment-46772927
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've merged these two changesets in 6cfa38ce7d5bae41e32f50c82efafa98c3ba34f4. A few notes:
- I've kept the httpd virtualhost changes, as breaking it isn't nice.
- I've incorporated `mainConfigFile` and `cgiConfigFile`
- Nagios plugins have been upgraded
- It correctly specifies the right statedir
- Everything has been systemdified.
- It removes some of the default `objectDefs`, since we need to modify some of them.

We've done this because we need Nagios in production and nobody else is maintaining this. In lieu of that, I find these acceptable, and it's not hard to restore the prior changes to `objectDefs` at least (and I'd be open to changing the default back).

I didn't put these in separate packages, because it's pointless. Nagios 2 doesn't even see CVE updates anymore, and having two separate modules with completely identical configurations is confusing. We're not going to maintain it. We could expose the package selection in the module, but that's also confusing depending on what plugins or configuration options may be available. There's no point in wasting space and resources on Hydra as well as confusing people.
