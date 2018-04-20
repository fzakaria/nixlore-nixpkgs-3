From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.14.6 -> 1.16.1
Date: Fri, 20 Apr 2018 15:01:22 +0000
Message-ID: <30881.c383124752@nixpkgs.nixlore.dev>
In-Reply-To: <30881@nixpkgs.nixlore.dev>
References: <30881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30881#issuecomment-383124752
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put this in a private overlay, and it was causing recompiles of all kinds of things, down to libgtk. I have no idea how bundler could possibly cause libgtk to recompile, but removing the overlay fixed it.

I think the policy here should be to prefer updating core modules like bundler, and let dependants figure it out. Especially big bad stuff like Gitlab shouldn't cause this to be held back.

I run into constant "you've already activated bundler 1.16.x but are trying to activate 1.14.x" while trying to work, even without that overlay.
