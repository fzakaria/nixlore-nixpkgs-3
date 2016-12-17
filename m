From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS stage-2 fails cryptically when invoked with /proc but without /run
Date: Sat, 17 Dec 2016 10:18:37 +0000
Message-ID: <21224.c267755001@nixpkgs.nixlore.dev>
In-Reply-To: <21224@nixpkgs.nixlore.dev>
References: <21224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21224#issuecomment-267755001
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Off the top of my head it is the intended behavior. My idea was that if `/proc` is already mounted, something already has handled all the needed mounts -- so this is to save us from checking every mount in hopes of saving some time during boot. I didn't know of any cases when it's not so on NixOS -- can you describe yours?
