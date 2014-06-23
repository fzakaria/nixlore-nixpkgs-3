From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] RFC: collectd: enable a bunch of plugins (by adding more deps)
Date: Mon, 23 Jun 2014 07:16:46 +0000
Message-ID: <2951.c46812649@nixpkgs.nixlore.dev>
In-Reply-To: <2951@nixpkgs.nixlore.dev>
References: <2951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2951#issuecomment-46812649
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That'd be a good idea for external plugins. Currently, I'm only enabling internal plugins... so there is nothing that can be split into something like "collectdPackages" (yet). Look at the patch and you'll see.

I wonder if multiple-outputs can help with this. But all plugins install to "lib/collectd/", so unless there are ways to manually define a filter to split out each plugin/library into its own "package", I guess not :-/
