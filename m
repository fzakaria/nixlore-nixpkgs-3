From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mikutter: 3.5.14 -> 3.8.6
Date: Thu, 04 Apr 2019 14:41:28 +0000
Message-ID: <58966.c479925809@nixpkgs.nixlore.dev>
In-Reply-To: <58966@nixpkgs.nixlore.dev>
References: <58966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58966#issuecomment-479925809
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently get an error trying to run the result.  I suspect that the reason for this is because the `GIO_EXTRA_MODULES` from `bundlerEnv` is not included. Does anyone know of a way to fix this?

For reference, I will paste the logs below:
```console
$ mikutter
GLib-GObject-CRITICAL **: g_object_get_qdata: assertion 'G_IS_OBJECT (object)' failed
	from /nix/store/86gvpwylbiqw2g7897qzaihp79094y6z-mikutter-3.8.6/core/plugin/gtk/gtk.rb:70:in `block (2 levels) in <top (required)>'
	from /nix/store/gz1iflxha60p1hc3dy8wkd6c3qr7dm2i-ruby2.5.5-pluggaloid-1.1.1/lib/ruby/gems/2.5.0/gems/pluggaloid-1.1.1/lib/pluggaloid/listener.rb:25:in `call'
	from /nix/store/gz1iflxha60p1hc3dy8wkd6c3qr7dm2i-ruby2.5.5-pluggaloid-1.1.1/lib/ruby/gems/2.5.0/gems/pluggaloid-1.1.1/lib/pluggaloid/event.rb:97:in `block (2 levels) in call_all_listeners'
	from /nix/store/gz1iflxha60p1hc3dy8wkd6c3qr7dm2i-ruby2.5.5-pluggaloid-1.1.1/lib/ruby/gems/2.5.0/gems/pluggaloid-1.1.1/lib/pluggaloid/event.rb:96:in `each'
	from /nix/store/gz1iflxha60p1hc3dy8wkd6c3qr7dm2i-ruby2.5.5-pluggaloid-1.1.1/lib/ruby/gems/2.5.0/gems/pluggaloid-1.1.1/lib/pluggaloid/event.rb:96:in `block in call_all_listeners'
	from /nix/store/gz1iflxha60p1hc3dy8wkd6c3qr7dm2i-ruby2.5.5-pluggaloid-1.1.1/lib/ruby/gems/2.5.0/gems/pluggaloid-1.1.1/lib/pluggaloid/event.rb:95:in `catch'
	from /nix/store/gz1iflxha60p1hc3dy8wkd6c3qr7dm2i-ruby2.5.5-pluggaloid-1.1.1/lib/ruby/gems/2.5.0/gems/pluggaloid-1.1.1/lib/pluggaloid/event.rb:95:in `call_all_listeners'
	from /nix/store/gz1iflxha60p1hc3dy8wkd6c3qr7dm2i-ruby2.5.5-pluggaloid-1.1.1/lib/ruby/gems/2.5.0/gems/pluggaloid-1.1.1/lib/pluggaloid/event.rb:49:in `block in call'
	from /nix/store/isaj91k807cq6803ha6398naq96hag3g-ruby2.5.5-delayer-0.0.2/lib/ruby/gems/2.5.0/gems/delayer-0.0.2/lib/delayer/procedure.rb:24:in `run'
	from /nix/store/isaj91k807cq6803ha6398naq96hag3g-ruby2.5.5-delayer-0.0.2/lib/ruby/gems/2.5.0/gems/delayer-0.0.2/lib/delayer/extend.rb:58:in `run_once'
	from /nix/store/isaj91k807cq6803ha6398naq96hag3g-ruby2.5.5-delayer-0.0.2/lib/ruby/gems/2.5.0/gems/delayer-0.0.2/lib/delayer/extend.rb:30:in `run'
	from /nix/store/isaj91k807cq6803ha6398naq96hag3g-ruby2.5.5-delayer-0.0.2/lib/ruby/gems/2.5.0/gems/delayer-0.0.2/lib/delayer.rb:43:in `method_missing'
	from /nix/store/86gvpwylbiqw2g7897qzaihp79094y6z-mikutter-3.8.6/core/plugin/gtk/delayer.rb:10:in `block in boot'
	from /nix/store/86gvpwylbiqw2g7897qzaihp79094y6z-mikutter-3.8.6/core/plugin/gtk/mainloop.rb:10:in `main'
	from /nix/store/86gvpwylbiqw2g7897qzaihp79094y6z-mikutter-3.8.6/core/plugin/gtk/mainloop.rb:10:in `mainloop'
	from /nix/store/86gvpwylbiqw2g7897qzaihp79094y6z-mikutter-3.8.6/mikutter.rb:69:in `boot!'
	from /nix/store/86gvpwylbiqw2g7897qzaihp79094y6z-mikutter-3.8.6/mikutter.rb:105:in `<main>'
```
