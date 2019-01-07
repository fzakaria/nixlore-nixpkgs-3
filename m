From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [linux-hardened] RANDSTRUCT can't be enabled, issues with out of tree modules
Date: Mon, 07 Jan 2019 19:07:50 +0000
Message-ID: <53592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53592
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've had to disable the RANDSTRUCT kernel GCC plugin due to issues with out-of-tree modules. It seems like the RANDSTRUCT seed that gets picked is different for kernel builds vs. module builds, causing module loading to fail:

    Jan 06 05:31:02 yew.delroth.net kernel: wireguard: version magic '4.20.0 SMP mod_unload modversions RANDSTRUCT_PLUGIN_844e5ec4998ce0aa52b0d78fee70e491e939d7be14b88eb3af6184ed5d811399' should be '4.20.0 SMP mod_unload modversions RANDSTRUCT_PLUGIN_76391e9f4a29959bd84176fb339a135e386d12fa3bcfe5032139107ca71ba9a3'

Filing this to track a fix so we can later on re-enable RANDSTRUCT.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53592
