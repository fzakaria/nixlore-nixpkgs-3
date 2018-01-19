From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-steam-integration: Append "Settings" to launcher menu item
Date: Fri, 19 Jan 2018 12:19:11 +0000
Message-ID: <34020.c358951133@nixpkgs.nixlore.dev>
In-Reply-To: <34020@nixpkgs.nixlore.dev>
References: <34020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34020#issuecomment-358951133
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benley As @dtzWill said, the `postInstall` isn't executed. So this patch doesn't actually do anything.

But you can put your sed line in the postPatch and change the filename from `$out/share/applications/lsi-settings.desktop` to `data/lsi-settings.desktop.in`.
