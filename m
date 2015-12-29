From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VBoxManage should be suid when hardening is enabled
Date: Tue, 29 Dec 2015 10:43:41 +0000
Message-ID: <12005.c167763516@nixpkgs.nixlore.dev>
In-Reply-To: <12005@nixpkgs.nixlore.dev>
References: <12005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12005#issuecomment-167763516
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`VBoxManage` shouldn't be suid in hardened mode as well (only those binaries that drop priviliges properly), but it should call the corresponding setuid wrappers, which I think didn't happen here.
