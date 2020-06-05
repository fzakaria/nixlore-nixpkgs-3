From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sane config dir saved in environment variable, requiring logout/login on switch
Date: Fri, 05 Jun 2020 15:11:50 +0000
Message-ID: <26727.c639556084@nixpkgs.nixlore.dev>
In-Reply-To: <26727@nixpkgs.nixlore.dev>
References: <26727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26727#issuecomment-639556084
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think this has been changed. I disabled the sane config in my system, because it also injects `LD_LIBRARY_PATH`, which affects the search path and startup time of *every single binary*.

```
  env = {
    SANE_CONFIG_DIR = config.hardware.sane.configDir;
    LD_LIBRARY_PATH = [ "${saneConfig}/lib/sane" ];
  };
```

This is everything but … sane. :drum:
