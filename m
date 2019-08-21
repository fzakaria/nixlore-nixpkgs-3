From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: fix imperative containers
Date: Wed, 21 Aug 2019 18:50:29 +0000
Message-ID: <67179.c523600604@nixpkgs.nixlore.dev>
In-Reply-To: <67179@nixpkgs.nixlore.dev>
References: <67179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67179#issuecomment-523600604
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! I think this is the root cause:

> machine# [   47.117609] container foo[8800]: cat: /run/containers/foo.pid: No such file or directory

It seems like we, unfortunately, can't declare /run/containers as a runtime directory of the service because we are using it after it exited, so I reverted this change.

Tests should be fixed now.
