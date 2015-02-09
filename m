From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] IPv6 containers and NAT
Date: Mon, 09 Feb 2015 08:19:08 +0000
Message-ID: <6208.c73471759@nixpkgs.nixlore.dev>
In-Reply-To: <6208@nixpkgs.nixlore.dev>
References: <6208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6208#issuecomment-73471759
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use containers to manage my services internally, but I want them to appear on the same public IP (both v4 and v6), that is the main server IP. That's why I use IPv6 NAT.

Lennart Pottering explains the point in a comment on [this post](https://plus.google.com/+LennartPoetteringTheOneAndOnly/posts/TJXfHmMUmbM), I just copy the comment here since I can't link to a specific comment on Google+:

> Well, if you consider nspawn containers less "autonomous machines on their own" and more "appliance sandboxes" then it might very well make sense to deploy IPv6 NAT for this, so that for the outside everything appears to be coming from the same host, instead of dumping onto the outside via the address namespace how the system is internally partitioned into containers.
