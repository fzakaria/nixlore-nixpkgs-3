From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild overwrites existing files in /etc
Date: Sun, 22 Jan 2017 15:55:38 +0000
Message-ID: <22005.c274339140@nixpkgs.nixlore.dev>
In-Reply-To: <22005@nixpkgs.nixlore.dev>
References: <22005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22005#issuecomment-274339140
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs 
1. IMHO, a failure should trigger an error.
2. add a file in /etc/xxx is supported in nixos with `environment.etc` attribute

Example: 
 `environment.etc."pulse/daemon.conf".text = "flat-volumes = no"`

an existing file can be fetched with `builtins.readFile`
