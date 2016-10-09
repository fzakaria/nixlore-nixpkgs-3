From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: always enable with-kerberos on darwin
Date: Sun, 09 Oct 2016 19:16:47 +0000
Message-ID: <19387.c252506211@nixpkgs.nixlore.dev>
In-Reply-To: <19387@nixpkgs.nixlore.dev>
References: <19387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19387#issuecomment-252506211
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if it isn't strictly required, I'm in favor of enabling kerberos in the default openssh because it will make life a lot easier for anybody who has GSSAPI-related options in their system ssh_config or ~/.ssh/config.  Without it, kerberized ssh users have to jump through extra hoops to build custom overrides for things like git, and any other tool that uses ssh internally.  This ends up cascading down as far as causing a rebuild of rust on my systems, which takes hours and hours...

Is there a reason that nixpkgs does not default to building ssh with kerberos support?  Is it just to reduce closure sizes?
