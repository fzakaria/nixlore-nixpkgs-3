From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prosody: add MUC extraConfig + fixes
Date: Sun, 03 May 2020 21:51:34 +0000
Message-ID: <86649.c623188101@nixpkgs.nixlore.dev>
In-Reply-To: <86649@nixpkgs.nixlore.dev>
References: <86649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86649#issuecomment-623188101
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed.

This test, together with the two prosody ones were broken for a long time actually. The `send-xmpp.py` script was always exiting with a 0 code, regardless of the script outcome. #86067 is trying its best to fix that :/

After a quick scan, it looks like the ebjabberd test is lacking the http_upload support, which we now aim to ship by default, we'll definitely need to setup this module for this test to pass.

I added this to my todo list.

This matter is however out of scope for this PR, let's merge this ;)
