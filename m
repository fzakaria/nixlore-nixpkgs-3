From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Tue, 02 Feb 2021 02:01:35 +0000
Message-ID: <85039.c771291491@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-771291491
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changed almost everything a bit

switched to rasdaemon to v0.6.6-18-gc329012
v0.6.6 introduced Corrected Error Preemptive Failure Analysis, a feature to disable memory pages with recurring errors
the configuration for when a page is disabled is set via /etc/sysconfig/rasdaemon which is hard coded in the latest release
therefore, moved to latest master commit (though it's an intermediate commit that makes this configurable)

edac and aer tests look like they may work, except the machine features required for them are not present in the nixosTest VM

the mce test seems to assume `mcelog` is being used,
`mce-test` may be applicable for this application, unfortunately the package doesn't yield an output
(compilation failure without nix build failure...)
i don't recall this happening the last time i looked at it...

i'll try to run the tests on bare metal, though that may take me a while to get around to
if anyone knows how to get them working in a VM, that'd be nice.
