From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pidgin does not find purple plugins
Date: Mon, 06 Apr 2020 13:25:46 +0000
Message-ID: <84452.c609792998@nixpkgs.nixlore.dev>
In-Reply-To: <84452@nixpkgs.nixlore.dev>
References: <84452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84452#issuecomment-609792998
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pidgin will not see the plugins when they are installed directly via `systemPackages`. Instead, put this expression in `systemPackages`:

`(pidgin.override { plugins = [ purple-hangouts purple-facebook purple-matrix ]; })`
