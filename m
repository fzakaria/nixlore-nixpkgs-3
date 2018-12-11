From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option to make dhcpcd non-blocking
Date: Tue, 11 Dec 2018 07:59:18 +0000
Message-ID: <50930.c446106645@nixpkgs.nixlore.dev>
In-Reply-To: <50930@nixpkgs.nixlore.dev>
References: <50930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50930#issuecomment-446106645
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what should be done is actually `systemd.services.dhcpcd.serviceConfig.Type = "simple";` as I don't think dhcpcd forks to background at all.
