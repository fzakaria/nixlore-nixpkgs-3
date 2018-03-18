From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtbase: force to use bash in glibc system() and popen() calls
Date: Sun, 18 Mar 2018 12:17:38 +0000
Message-ID: <37082.c373993929@nixpkgs.nixlore.dev>
In-Reply-To: <37082@nixpkgs.nixlore.dev>
References: <37082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37082#issuecomment-373993929
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 `system` *is* relying on `/bin/sh`. Not strictly in the standard, but in every single actual implementation I know of.

As for "why not make it the default glibc", I don't know. I tried proposing it years ago and it was rejected. Note that it's not completely trivial, as there is a bootstrapping issue to fix, but certainly fixable. See e.g. https://github.com/NixOS/nixpkgs/pull/4998 (though the conversation spread across multiple threads)
