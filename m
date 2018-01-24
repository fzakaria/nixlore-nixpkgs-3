From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poor quality of aria2 package
Date: Wed, 24 Jan 2018 20:09:25 +0000
Message-ID: <34241.c360258053@nixpkgs.nixlore.dev>
In-Reply-To: <34241@nixpkgs.nixlore.dev>
References: <34241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34241#issuecomment-360258053
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first thing would be probably to move the aria2rpc file to /bin and make it executable? any suggestions how you can do that?

then add ruby modules:
 'xmlrpc/client'
 'pp'
 'optparse'
to the package

then add the --rpc-listen-all to the execstart default line.

Also import aria2 in the modules.nix file
