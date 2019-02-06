From: "b333z" <b333z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM tests broken with 4.14 kernel on host
Date: Wed, 06 Feb 2019 13:13:03 +0000
Message-ID: <54876.c461018103@nixpkgs.nixlore.dev>
In-Reply-To: <54876@nixpkgs.nixlore.dev>
References: <54876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54876#issuecomment-461018103
X-GitHub-Login: b333z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also experiencing boot failures & blue screens on some win vm's, our last known good is nixos/nixpkgs-channels@97e0d53d669, but think its just down to 4.14.93 is ok but .94 & .95 (and think we tried .96?) shows the issue for us.

Looking at the [v4.14.94 changelog](https://cdn.kernel.org/pub/linux/kernel/v4.x/ChangeLog-4.14.94) I've wondered if https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/log/?h=4124a4cff344abbf8187775eb643d9827830e715 might be the one (just because its the only non-arm, kvm related commit from a quick look), but been unable to test a revert on an effected system as yet to confirm.
