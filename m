From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The piwik module has permission errors related to the unix socket it uses.
Date: Tue, 01 Aug 2017 10:20:54 +0000
Message-ID: <27704.c319331002@nixpkgs.nixlore.dev>
In-Reply-To: <27704@nixpkgs.nixlore.dev>
References: <27704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27704#issuecomment-319331002
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> although I really should have read the module :)

While it's always a good idea, I still want to strive for a module that doesn't require that. 😉 

I don't think `if cfg.services.piwik.nginx == null then null else "nginx";` will still fail at build time, right? But that's definitely something I want to keep, to stop it from failing at runtime. php-fpm's startup will fail if no webServerUser is set.

I think we should not add a default here, but look into whether we can either use something like `if nginx != null and webServerUser attribute does not exist then webServerUser = "nginx" to overwrite the setting in the config part and not the option part. Or if that doesn't work out, directly putting that into the `listen.owner = ${cfg.webServerUser}` part.

Additionally, we should state in the docs of the webServerUser option that it's mandatory if nginx attribute is not used, and in the enable option that either webServerUser or nginx option is mandatory. 
It was shown to me that documenting the fact it's mandatory + no default is the way other modules handle this situation as well.

Do you want to work on this? Alternatively, I think I can take care of this the day after tomorrow.
