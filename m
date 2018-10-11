From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/hardened: Do not limit user namespaces if Nix's sandbox builds are enabled
Date: Thu, 11 Oct 2018 23:18:39 +0000
Message-ID: <48207.c429153335@nixpkgs.nixlore.dev>
In-Reply-To: <48207@nixpkgs.nixlore.dev>
References: <48207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48207#issuecomment-429153335
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DIzFer IMHO you could just add an assertion about the state of both options and print a message that either user namespaces should be enabled or nix sandboxing has to be disabled. It would probably be good to be a bit verbose about it and mention in the message which options to set.

@joachifm has a point here, implicitly enabling user namespaces might be a bad for current users of the hardened profile. For instance, if you use nixops to deploy your machines, the target machines won't ever have to run a nix build so sandboxing could've still been enabled without running into trouble. Enabling user namespaces for those users without notifying them is probably not a good idea and a warning can easily be overlooked. (Happened to me a few times.)
