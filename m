From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kontact does find Kontact/Plugin service type -> empty window
Date: Tue, 28 Dec 2021 10:10:37 +0000
Message-ID: <41426.c1001985848@nixpkgs.nixlore.dev>
In-Reply-To: <41426@nixpkgs.nixlore.dev>
References: <41426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41426#issuecomment-1001985848
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not stale. There's something bigger going on here, specifically relating to the `grantlee.template: "Plugin library 'kde_grantlee_plugin' not found."` error.

When I run kontact, kmail, kaddress, or korganizer via terminal, they all work perfectly. When run via KRunner (which uses systemd), I see odd behaviour similar to this, suggesting an environment issue.

Dumping the environment variables for each shows significant differences - I've attached the dumps for reference.
[kontact-logs.zip](https://github.com/NixOS/nixpkgs/files/7784104/kontact-logs.zip)

EDIT: This only happens on Wayland, it's fine on X.
