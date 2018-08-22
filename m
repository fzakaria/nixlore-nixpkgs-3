From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theano stopped working: attempts to use a wrapped linker at runtime
Date: Wed, 22 Aug 2018 15:10:52 +0000
Message-ID: <45463.c415067227@nixpkgs.nixlore.dev>
In-Reply-To: <45463@nixpkgs.nixlore.dev>
References: <45463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45463#issuecomment-415067227
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad to here it is working for you now as it was puzzling because I did test it and it worked for me.

My best guess as to what happened is you was maybe your `HOME` environment variable wasn't set? The impure error occurs when something outside of nix or `$HOME/.theano` gets linked in.
