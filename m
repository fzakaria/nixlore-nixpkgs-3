From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ltrace does not show function calls to selfmade shared library
Date: Tue, 28 Aug 2018 08:32:57 +0000
Message-ID: <45152.c416498207@nixpkgs.nixlore.dev>
In-Reply-To: <45152@nixpkgs.nixlore.dev>
References: <45152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45152#issuecomment-416498207
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the same issue, but I'm throwing it out there. I once spent a lot of time wondering why ltrace "didn't work" with programs built in Nix environments. In the end I found that I had to "export hardeningDisable=all" before invoking gcc.
