From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reconnect to machine after hibernation in a test
Date: Tue, 19 Jul 2016 02:30:16 +0000
Message-ID: <8005.c233514160@nixpkgs.nixlore.dev>
In-Reply-To: <8005@nixpkgs.nixlore.dev>
References: <8005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8005#issuecomment-233514160
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found the core of the problem and workarounded it; the test is in https://github.com/NixOS/nixpkgs/commit/9cc70b419cc75bbf7f3224ad9f6848760adac1fd. I'll copy my description of the problem from comments:

9P doesn't support reconnection to virtio transport after a hibernation.
Therefore, machine just hangs on any Nix store access.
To work around it we run a daemon which listens to a TCP connection and
try to connect to it as a test.
