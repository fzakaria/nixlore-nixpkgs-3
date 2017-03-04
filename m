From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My DNS setup no longer works.
Date: Sat, 04 Mar 2017 15:38:23 +0000
Message-ID: <23431.c284158999@nixpkgs.nixlore.dev>
In-Reply-To: <23431@nixpkgs.nixlore.dev>
References: <23431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23431#issuecomment-284158999
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently named is started through a through a point less script instead of `ExecStart`. Maybe the shell is still running, so the named process is not reaped. @joachifm where does the initial resolver list comes from, when the update already requires DNS? At some point the default dnscrypt resolver stopped working for me. So I switched to `dnscrypt-proxy.resolverName = "cs-de";`
