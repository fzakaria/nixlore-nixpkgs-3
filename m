From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rw: init at 1.0
Date: Thu, 19 Apr 2018 13:25:32 +0000
Message-ID: <39150.c382734081@nixpkgs.nixlore.dev>
In-Reply-To: <39150@nixpkgs.nixlore.dev>
References: <39150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39150#issuecomment-382734081
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill unfortunately not; instead of creating separate platforms for new OS releases, we opted (for ease of maintenance mostly) to homogenize the macOS platforms by papering over their differences. I think we currently do our best to look like 10.11, which means that `clock_gettime` isn't available. At some point we'll probably drop support for 10.11 and start pretending to be 10.12 or maybe even 10.13, and then this will work, but for now I think it'll be broken, unless you really want it to be available in nixpkgs, in which case you can hack around the limitation in this one derivation.
