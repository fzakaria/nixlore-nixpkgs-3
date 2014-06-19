From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improvements for declarative nixos containers
Date: Thu, 19 Jun 2014 21:25:48 +0000
Message-ID: <3021.c46618885@nixpkgs.nixlore.dev>
In-Reply-To: <3021@nixpkgs.nixlore.dev>
References: <3021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3021#issuecomment-46618885
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh really dammit, I tried searching for what it might affect and couldn't spot anything.

Can you point me towards where imperative containers might use the unit, and I'll investigate?

The reloading issues were that it simply didn't reload anything. Changes to the container's config would not trigger a switch in the container at all for anything I tried. It had a "FIXME" label next to the reload, so I'm guessing it never worked? 

Separate units were also required so that each unit could be tailored individually. I've just added a `wantedBy`so far, but when there are more complex dependencies between containers, it is going to be useful to allow more customisation of the container service.
