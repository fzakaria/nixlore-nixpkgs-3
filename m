From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxappearance unable to save gtk2 settings
Date: Sat, 01 Jul 2017 14:46:27 +0000
Message-ID: <26909.c312436012@nixpkgs.nixlore.dev>
In-Reply-To: <26909@nixpkgs.nixlore.dev>
References: <26909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26909#issuecomment-312436012
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, the writeup is clear and easy to read. The only thing I would add at the end would be a recommendation to split the reading and writing of configuration. Extend the existing heuristic for reading by adding `$XDG_CONFIG_HOME` in the mix and introduce a new writing heuristic that would use `$GTK2_RC_FILES`, `$XDG_CONFIG_HOME/gtkrc-2.0` in order of preference. Deprecate `$HOME/.gtkrc-2.0`.
