From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3b: separate wrapper derivation to easily override cdrtools (e.g. with cdrkit)
Date: Fri, 03 Aug 2018 16:31:50 +0000
Message-ID: <44268.c410307401@nixpkgs.nixlore.dev>
In-Reply-To: <44268@nixpkgs.nixlore.dev>
References: <44268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44268#issuecomment-410307401
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp That's interesting .. do you run cdrtools as root or at least with special capabilities (k3b as root, or cdrecord as setuid or modified with setcap)?

Given your observation, I see three possible scenarios here:
* Run k3b with cdrtools installed with special capabilities: This seems to be the official way to do it, see http://cdrtools.sourceforge.net/private/man/cdrecord/cdrecord.1.html or https://negativo17.org/cdrtools/ .
* Run k3b with cdrtools without any special privileges: this fails on my machine
* Run k3b with cdrkit: works on my machine

I hesitate to add both cdrtools and cdrkit to the PATH: k3b lets the user decide which to use, but it stores this choice as an absolute path (/nix/store/123abc..-cdrtools/bin/cdrecord) in its configuration file. Therefore I expect k3b to get confused if those paths change due to an update.

I'm wondering if it makes sense to create three k3b derivations for the scenarios above, or one without a wrapper that can easily be extended with a wrapper containing cdrtools or cdrkit or maybe nothing so that k3b finds wrappers in /run/wrappers/bin . Would that be a good idea?
