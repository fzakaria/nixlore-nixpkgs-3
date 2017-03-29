From: "vegai" <vegai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.dnsExtensionMechanism = true as default breaks my DNS queries in 17.03
Date: Wed, 29 Mar 2017 05:28:32 +0000
Message-ID: <24433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24433
X-GitHub-Login: vegai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This commit changed dnsExtensionMechanism to default=true
https://github.com/NixOS/nixpkgs/commit/11696e290dc8f14027cbd6000bed9a519100cafd

Don't know about the general public, but at least my router (Linksys WRT1900) ain't ready for that stuff yet. Thus about 90% (no clue why not 100%, did not debug more closely) of all my DNS queries start to fail when I upgraded to 17.03. No problems after setting dnsExtensionMechanism=false and/or manually removing "options edns0" from resolv.conf.

Perhaps =true should not be the default. I haven't seen any other distro use it yet. Or if it is the default, it should be added into the default configuration.nix with an explanation because of the risk of breakage.


### Steps to reproduce

Use a shitty router. Upgrade to 17.03.


## Technical details

* System: (NixOS: 17.03)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24433
