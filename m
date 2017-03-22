From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container tool is broken if $NIXOS_CONFIG environment variable is set
Date: Wed, 22 Mar 2017 13:16:58 +0000
Message-ID: <22948.c288394717@nixpkgs.nixlore.dev>
In-Reply-To: <22948@nixpkgs.nixlore.dev>
References: <22948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22948#issuecomment-288394717
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is caused by the fact that I have the environment variable `$NIXOS_CONFIG` defined in my environment:

~~~
# declare -p NIXOS_CONFIG 
declare -x NIXOS_CONFIG="/etc/nixos/configuration-latitude.nix"
~~~

With that variable defined, container operations fail. If I remove the variable, containers work fine.
