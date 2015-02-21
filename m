From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient module: fix module
Date: Sat, 21 Feb 2015 19:35:34 +0000
Message-ID: <6448.c75388472@nixpkgs.nixlore.dev>
In-Reply-To: <6448@nixpkgs.nixlore.dev>
References: <6448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6448#issuecomment-75388472
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a quick look.

types.string is deprecated; use either 'str' or 'lines'. There is one "ddclient" string literal that can be replaced with ddclientUser attribute. Systemd service descriptions should be capitalized. I suggest "Dynamic DNS Client".

Was the service forking before? (I don't know the "jobs" interface that well.) Well anyway, I was just going to say that forking is just one of the ways systemd can use to know when a service has finished initializing itself and is fully started. Systemd "simple" services (the default type if no Type= is set) are assumed to be ready immediately. That is seldom correct. If another service depend on ddclient, it may be started too early. So be careful with Type=simple.

Otherwise, +1.
