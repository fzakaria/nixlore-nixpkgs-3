From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: use RuntimeDirectory, StateDirectory
Date: Tue, 01 May 2018 13:58:53 +0000
Message-ID: <39083.c385676955@nixpkgs.nixlore.dev>
In-Reply-To: <39083@nixpkgs.nixlore.dev>
References: <39083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39083#issuecomment-385676955
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like

- start tor in a net-less VM and check for the process to come up,
- in a net-full VM (in a separate test because some countries block Tor's public nodes) check for "Bootstrapped: 100%" in the log
- create a hidden service, try to connect from another VM

?

That, indeed, would be nice.
