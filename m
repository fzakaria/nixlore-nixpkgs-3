From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theano stopped working: attempts to use a wrapped linker at runtime
Date: Mon, 05 Nov 2018 14:56:48 +0000
Message-ID: <45463.c435904421@nixpkgs.nixlore.dev>
In-Reply-To: <45463@nixpkgs.nixlore.dev>
References: <45463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45463#issuecomment-435904421
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hummm.  That second failure is odd.  I wonder why it is using `/run/user/1063`.  Is there something else set in your environment or is something new Theano.  What do you get if you do
```
declare -p | fgrep /run/user/1063
```
In my environment, the only reference I have to /run/user is `XDG_RUNTIME_DIR`.  Maybe Theano is now using `XDG_RUNTIME_DIR` as a place for object files too?

Thanks!  -Tyson
