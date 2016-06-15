From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5.6 applications SIGSEGV at start
Date: Wed, 15 Jun 2016 19:48:58 +0000
Message-ID: <16255.c226299491@nixpkgs.nixlore.dev>
In-Reply-To: <16255@nixpkgs.nixlore.dev>
References: <16255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16255#issuecomment-226299491
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly this one. Interesting -- where would it find Qt 5.6.0 libraries from...?

Maybe try `LD_DEBUG=libs` and see the logs (you would need to find where `libqxcb.so` is loaded -- it's the reason I think).

EDIT: better first look for `QT_PLUGIN_PATH` indeed.
