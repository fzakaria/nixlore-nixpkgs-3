From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/hardened: Do not limit user namespaces if Nix's sandbox builds are enabled
Date: Thu, 11 Oct 2018 16:19:04 +0000
Message-ID: <48207.c429020025@nixpkgs.nixlore.dev>
In-Reply-To: <48207@nixpkgs.nixlore.dev>
References: <48207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48207#issuecomment-429020025
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is certainly more convenient.  Implicitly enabling userns, however, somewhat goes against the idea of the hardened profile (at least as I think of it) which is to default to paranoid settings even if it breaks stuff. In that sense, the failures you're seeing are very much a feature and not a bug :)

My preference is to instead notify the user that these options are incompatible (and perhaps reify userns as an option in its own right, to not require knowledge of the sysctl knob). Doing so would enhance UX somewhat, by promoting the run-error to build-error at least.

Now, if greater convenience gets more users to run hardened that'd be great, which speaks in favour of this PR. I worry, though, that not everyone will realize that Nix sandboxing permits features that have historically been quite problematic from a security perspective.
(IMO, security sensitive machines should not be building stuff at all, sandbox or no, but this might be an idiosyncratic view ...)

Anyway, I'm happy to defer to user desires, these are just my 2c.
