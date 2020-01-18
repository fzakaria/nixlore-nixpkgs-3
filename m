From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade causes high cpu and memory load
Date: Sat, 18 Jan 2020 12:44:58 +0000
Message-ID: <77971.c575895408@nixpkgs.nixlore.dev>
In-Reply-To: <77971@nixpkgs.nixlore.dev>
References: <77971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77971#issuecomment-575895408
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like you want to use a builder to build packages on another machine so your primary machine doesn't have to. You can do that.

If you're interested in limiting system resources used by the build I think you can do that too using some `systemd` options on the service running your update. [This](https://unix.stackexchange.com/a/495013) seems like a reasonable place to start.
