From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS4 server with Kerberos does not work
Date: Sat, 23 Nov 2019 20:21:06 +0000
Message-ID: <72722.c557829795@nixpkgs.nixlore.dev>
In-Reply-To: <72722@nixpkgs.nixlore.dev>
References: <72722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72722#issuecomment-557829795
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `rpc-gssd.service` is needed for Kerberos/NFS mounts. This doesn't quite fix the above tests, but at least gets a different error.

From what I remember from Debian, `rpc-svcgssd` is also required, but that doesn't seem to be packaged in NixOS. ~~That might have been only for NFSv3 though~~ that's `rpc.mountd`, so it looks like we need to package `rpc-svcgssd`, I'm on it :)
