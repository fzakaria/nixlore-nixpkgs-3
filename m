From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Wed, 03 Mar 2021 05:53:20 +0000
Message-ID: <85039.c789455274@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-789455274
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

W.R.T. the disk errors, there's an open issue that may be relevant, https://github.com/mchehab/rasdaemon/issues/10
i seem to recall these tests didn't have those errors when i first wrote them...

@Luflosi 
W.R.T. the missing drivers, can you try `sudo modprobe edac_core`?
i've got `edac_core` loaded via `amd64_edac_mod` (i'm on an AMD CPU)
though i don't recall it not working before i had that loaded
i'll remove my testing module and see if it fails for me too, when i next reboot

i'm not sure how to handle the `amd64_edac_mod` for non-AMD systems, or if it even adds any value to an AMD system vs just using `edac_core` (though it may add some error definitions)
