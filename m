From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager: uses hardcoded path to ping
Date: Wed, 23 Mar 2016 13:21:25 +0000
Message-ID: <14103.c200341378@nixpkgs.nixlore.dev>
In-Reply-To: <14103@nixpkgs.nixlore.dev>
References: <14103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14103#issuecomment-200341378
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NM tries to ping the default gateway on the other side of the connection to verify that IP connectivity has been established successfully.

IMHO, the proper way to do this is to let NM call `ping` without an absolute path and trust that the daemon has been started in an environment that has `ping` in `$PATH`.
