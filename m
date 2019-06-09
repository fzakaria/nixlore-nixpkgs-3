From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: fixes validation for cross-compilation
Date: Sun, 09 Jun 2019 16:40:33 +0000
Message-ID: <62853.c500227244@nixpkgs.nixlore.dev>
In-Reply-To: <62853@nixpkgs.nixlore.dev>
References: <62853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62853#issuecomment-500227244
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current validation only ensures the syntactical correctness of the resulting sshd configuration, so we shouldn't experience too much behavioral differences in that case, right?

I assumed that it would validate that options are set in valid ways, and that options are valid. Meaning that those cases could be problematic:

 * testing a configuration with new settings on an old sshd
 * new sshd with backwards incompatible options
 * sshd fork with misc. incompatible changes


If it only checks *syntax* it might be less of an issue, assuming at that point that an incompatible syntax using Open SSH sshd fork would likely not the module anyway.

* * *

> `-t`     Test mode.  Only check the validity of the configuration file and sanity of the  keys.
> This is useful for updating sshd reliably as configuration options may change.

This is not obvious whether it checks validity of options and values or only that it can parse the file.
