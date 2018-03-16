From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: drop DSA support, fixes #33381
Date: Fri, 16 Mar 2018 10:56:13 +0000
Message-ID: <36937.c373678883@nixpkgs.nixlore.dev>
In-Reply-To: <36937@nixpkgs.nixlore.dev>
References: <36937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36937#issuecomment-373678883
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue here is how to prevent irrevocably locking users out of remote machines. For instance, if you have a NixOps-deployed EC2 instance, and the only SSH key is a DSA key, then running `nixops deploy` with this PR will lock you of the instance, with no way to recover access.
