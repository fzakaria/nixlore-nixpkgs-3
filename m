From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] x11vnc: 0.9.13 -> 0.9.15, adding maintainer
Date: Wed, 17 Oct 2018 18:21:41 +0000
Message-ID: <48613.c430735443@nixpkgs.nixlore.dev>
In-Reply-To: <48613@nixpkgs.nixlore.dev>
References: <48613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48613#issuecomment-430735443
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I understand now. One would need to build that piece of C-code (by extracting it from the script) from within the derivation, install it, and then patch `Xdummy` such that it calls the binary in the right way with the LD_PRELOAD. I'm not sure what side effects there need to be taken into account. That certainly requires requires a full patch.
`Xdummy` did not exist in the old version?
