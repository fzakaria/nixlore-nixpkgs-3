From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: disable sound by default, if stateVersion >= 18.03
Date: Sat, 24 Feb 2018 22:27:02 +0000
Message-ID: <35355.c368265268@nixpkgs.nixlore.dev>
In-Reply-To: <35355@nixpkgs.nixlore.dev>
References: <35355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35355#issuecomment-368265268
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear I was okay with this change as long as it was conditional on some variable which specifies how "modern" is current NixOS configuration. However I also agree with @edolstra that `stateVersion` is unfit for this so we have no good way of determining.

Offtopic: @oxij made a good point that we should warn if `stateVersion` is not set. Instead we should have a special value that says "I want bleeding edge state assumptions and don't mind consequences".
