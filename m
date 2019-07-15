From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf service: init
Date: Mon, 15 Jul 2019 17:10:19 +0000
Message-ID: <62955.c511488277@nixpkgs.nixlore.dev>
In-Reply-To: <62955@nixpkgs.nixlore.dev>
References: <62955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62955#issuecomment-511488277
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jameysharp I'm just wary of using file flags for one-time initialization, no other reason. Maybe you have any ideas about how to ensure that this code runs only once?

I grepped through systemd-resolved and systemd-nspawn code today and I think you are right - nspawn and resolved don't communicate in any way, and it's up to user to specify desired `resolv.conf` behaviour (copy, bind, don't touch) for nspawn and specify mode of operation for resolved.

Therefore it'll indeed be better for this option to be top-level and various modules to deal with it in their various ways. I'll revert this change, thanks!
