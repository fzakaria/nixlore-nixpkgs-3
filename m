From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Be more obvious about using bash features
Date: Tue, 08 Jul 2014 13:54:02 +0000
Message-ID: <3207.c48338527@nixpkgs.nixlore.dev>
In-Reply-To: <3207@nixpkgs.nixlore.dev>
References: <3207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3207#issuecomment-48338527
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1 

The shebang path `/bin/bash` would be rewritten by the generic builder, so using it here would work. Still, I don't like use of `/bin/bash`, because that path doesn't exist on NixOS, which is misleading for people who look at that script.

Rewriting use of `[ ... ]` to `[[ ... ]]` seems pointless to me, though. Maybe a plain text comment saying "this script is guaranteed to be interpreted by bash" would be better?
