From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL cannot be reloaded in place for routine configuration changes
Date: Sun, 12 Feb 2017 12:35:48 +0000
Message-ID: <5915.c279215713@nixpkgs.nixlore.dev>
In-Reply-To: <5915@nixpkgs.nixlore.dev>
References: <5915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5915#issuecomment-279215713
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spinus @ocharles  I've tested my module (heh) and fixed remaining issues. I'll post it here before doing PR, if somebody can test too - I'd be welcome to hear feedback. It doesn't require patching Nixpkgs and is used as a typical module. It requires one PG restart on first switch. Tested on 16.09

Pros: service interface is not changed, your postgresql `configuration` and `authentication` changes no longer cause PG restart

https://gist.github.com/danbst/382852cae4d93664634e830fa1df4736
