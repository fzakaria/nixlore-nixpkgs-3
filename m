From: "cfricke" <cfricke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass show -c doesn't copy to clipboard
Date: Wed, 27 Jul 2016 13:27:41 +0000
Message-ID: <17296.c235584340@nixpkgs.nixlore.dev>
In-Reply-To: <17296@nixpkgs.nixlore.dev>
References: <17296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17296#issuecomment-235584340
X-GitHub-Login: cfricke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is related to #17267. `pass` uses bash's `exec -a` to overwrite the password in the clipboard after `$CLIP_TIME` passes. `exec` currently fails, therefore overwrites the password right away.
