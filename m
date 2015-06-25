From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Make mariadb conform to multiple-outputs
Date: Thu, 25 Jun 2015 07:19:45 +0000
Message-ID: <8494.c115136791@nixpkgs.nixlore.dev>
In-Reply-To: <8494@nixpkgs.nixlore.dev>
References: <8494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8494#issuecomment-115136791
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Sure I'll do that if / when this gets merged
- I'd rather avoid confusion between the package which contains binaries and the one which provides the includes / libs. Users will want to reference the mysql package for the binaries and man pages while the inputs should all use the library variant. Regular users shouldn't need to install the dev components.
- I actually need to fix this so that the main output only consists of the out output in the outputs list which systemPackages uses
- This should be built in but it is actually quite fast so not really an issue. We should standardize on the naming of outputs as well as what outputs are allowed to refer to each other. I think the list here represents the most sane allowances.
