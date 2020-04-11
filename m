From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How can I undefine a systemd option
Date: Sat, 11 Apr 2020 16:16:58 +0000
Message-ID: <84955.c612455870@nixpkgs.nixlore.dev>
In-Reply-To: <84955@nixpkgs.nixlore.dev>
References: <84955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84955#issuecomment-612455870
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably can't "undefine" a key in an attrset.
We could probably filter out keys that are `null`, but then we'd still have different behaviour between units fully defined in NixOS, and those deriving from upstream-shipped units, so not sure if it's a good idea.
