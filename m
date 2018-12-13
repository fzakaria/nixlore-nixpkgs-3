From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Munin: ability to use plugins from munin-contrib
Date: Thu, 13 Dec 2018 17:31:34 +0000
Message-ID: <17895.c447053721@nixpkgs.nixlore.dev>
In-Reply-To: <17895@nixpkgs.nixlore.dev>
References: <17895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17895#issuecomment-447053721
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workable stopgap until full contrib support can be implemented might be:

 1. add a `services.munin-node.extraPluginConfig` option that's appended to `munin-plugin.conf`, in the same manner as `services.munin-node.extraConfig`
 1. add a `services.munin-node.extraPlugins` option that lists additional plugin files to be symlinked into /etc/munin/plugins; at the moment it just blindly accepts whatever `munin-node-configure` outputs
 1. add a `services.munin-node.disabledPlugins` to replace the existing hard-coded disablement of `diskstats` (which may not even be needed anymore, but if it is we can make that the default value)

This lets users disable plugins at will (useful since `munin-node-configure` tends to be very aggressive in what it enables), and add new plugins by manually downloading them and referencing them from `extraPlugins` -- which isn't as nice as having all the contrib plugins available as part of the munin build, but is an improvement on the status quo.
