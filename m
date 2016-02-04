From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nix packages for plugins for Jenkins + allow using them in the service config.
Date: Thu, 04 Feb 2016 00:27:24 +0000
Message-ID: <12743.c179550658@nixpkgs.nixlore.dev>
In-Reply-To: <12743@nixpkgs.nixlore.dev>
References: <12743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12743#issuecomment-179550658
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for adding the commentary!

I don't know if what I'm referring to can be resolved without jenkins upstream changing how they manage the plugin uploads. The concern is: Suppose a plugin has a plugin version of 0.1. Can the data at the URL for that plugin change without the version changing? I suspect the plugin data can change without the plugin version changing. This would result in unstable builds: SHA mismatches. A solution that avoids this is what I was looking for.

I was examining 
- https://updates.jenkins-ci.org/1.642/latest/

and assuming the plugins in that directory are tied to jenkins version 1.642. I don't see a clear definition of what plugins are included in the jenkins-version specific directory.

With that considered, I say this change is good to go. :-) Any further refinement looks to require jenkins upstream to assure plugin packages for a given plugin version will not change without the plugin version changing.
