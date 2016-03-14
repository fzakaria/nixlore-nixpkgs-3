From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers with extraModules in host
Date: Mon, 14 Mar 2016 17:05:50 +0000
Message-ID: <13852.c196413570@nixpkgs.nixlore.dev>
In-Reply-To: <13852@nixpkgs.nixlore.dev>
References: <13852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13852#issuecomment-196413570
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that's how it works. When using imperative containers your containers function like completely independent machines and won't be bothered by your host at all.

With declarative containers your containers are part of your hosts config. NixOS handles your host&containers as one entity and builds&updates these together.

Both behaviors are nice to have and come in handy depending on your projects needs. Decide for on cause you can't mix them.
