From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] /run/mysqld now 0755 (instead 0700)
Date: Mon, 20 Apr 2015 18:00:49 +0000
Message-ID: <7482.c94525189@nixpkgs.nixlore.dev>
In-Reply-To: <7482@nixpkgs.nixlore.dev>
References: <7482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7482#issuecomment-94525189
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mysql driver is "smart" about the host named localhost and
automatically uses the socket instead of a TCP connection to the 127.0.0.1
address. I dont remember how to force it to use TCP but 127.0.0.1 might do
it. Anyway I think we should make this a configurable setting that defaults
to 0700 to preserve the old configuration. I also prefer things to be
locked down by default on my services.
On Apr 20, 2015 6:35 AM, "lethalman" notifications@github.com wrote:

> cc @MarcWeber https://github.com/MarcWeber
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/7482#issuecomment-94452014.
