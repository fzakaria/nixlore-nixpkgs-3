From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add hostname to /etc/hosts
Date: Mon, 26 Jan 2015 11:38:28 +0000
Message-ID: <5986.c71448576@nixpkgs.nixlore.dev>
In-Reply-To: <5986@nixpkgs.nixlore.dev>
References: <5986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5986#issuecomment-71448576
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The delay is probably caused by the fact that `myhostname` comes after `dns` in `nsswitch.conf`. So if Emacs tries to resolve the hostname but DNS lookup is slow, there will be a delay.
