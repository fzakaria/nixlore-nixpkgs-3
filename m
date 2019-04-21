From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Proposal: Engineering a Common "Plugin" Infrastructure
Date: Sun, 21 Apr 2019 02:09:21 +0000
Message-ID: <59344.c485218484@nixpkgs.nixlore.dev>
In-Reply-To: <59344@nixpkgs.nixlore.dev>
References: <59344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59344#issuecomment-485218484
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed the question mark next to jenkins and decided to dig in a bit mroe. 

* The relevant code is at nixos/modules/services/continuous-integration/jenkins/default.nix 
* the tool referenced `jenkinsPlugins2nix` does not (afaict) *build* the plugin. Only packages a pre-built plugin.
* only runtime dependencies would impact actually using the plugin
* jenkins itself is not built by nix but only packaged

I agree this puts jenkins in a different group than the above.
