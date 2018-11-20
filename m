From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kpcli: prompt shows ".kpcli-wrapped"
Date: Tue, 20 Nov 2018 17:53:50 +0000
Message-ID: <50845.c440370583@nixpkgs.nixlore.dev>
In-Reply-To: <50845@nixpkgs.nixlore.dev>
References: <50845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50845#issuecomment-440370583
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I understand the reason why --argv0 did not work now. Since this is an interpreted script, we are indeed setting Perl's argv[0] to the right value, but within Perl $0 will be the location of the wrapped script. So basename($0) -> .wrapped.kpcli.

Sent #50850 to just wrap the script manually and thus control the basename of the wrapped script.
