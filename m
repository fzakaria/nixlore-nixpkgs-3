From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running nginx master process as root no longer works correctly
Date: Thu, 09 Apr 2020 00:59:19 +0000
Message-ID: <84391.c611269766@nixpkgs.nixlore.dev>
In-Reply-To: <84391@nixpkgs.nixlore.dev>
References: <84391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84391#issuecomment-611269766
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone ahead and tested the above configuration snippet. I had to make a few tweaks and ended up with this as the required configuration to get `nginx` to run with `root` as the master process but `nginx` as the child processes:
```
services.nginx.appendConfig = let cfg = config.services.nginx; in ''user ${cfg.user} ${cfg.group};'';
systemd.services.ngnix.serviceConfig.User = lib.mkForce "root";
```

@nh2 can you please describe your requirement to run the master process as `root`? I'm not familiar with `nginx` so I have a hard time judging whether your case is an edge case or not.

@flokli depending on the answer from @nh2 we need to make a decision about whether we need to simply improve documentation, or improve documentation **and** modify the module code to make this use case better supported. I'm currently leaning toward this being a documentation only thing, but let's wait to hear what @nh2 has to say.
