From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mailman refactor
Date: Tue, 23 Jun 2020 09:56:02 +0000
Message-ID: <86177.c648038706@nixpkgs.nixlore.dev>
In-Reply-To: <86177@nixpkgs.nixlore.dev>
References: <86177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86177#issuecomment-648038706
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No hard feelings, thanks for making it right!

The idea about `mta` is to make it easier to integrate with e.g. already set-up postfix, quickly set one up for trying out mailmain and testing via NixOS tests.

It shouldn't attempt to provide full batteries included solution as that is out-of-scope but only the required mailman integration parts of its config. Done this way it should play nicely with existing setups or setups using `nixos-mailserver` (we use it in combination with Sympa) which is able to configure all the fluffy stuff you mention for you.

If the option feels too production-mailserver-suggestive to you we can add a description to it stating this explicitly - running a mailserver is not for everyone and certainly not easy to get right from scratch so it's probably a good idea to note that and e.g. suggest `nixos-mailserver` as a complete mailserver solution.

I'll give this a shot later when I'm done with the currently pending stuff.
