From: "loganbnielsen" <loganbnielsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cairomm library has the wrong include paths
Date: Mon, 29 Nov 2021 05:08:17 +0000
Message-ID: <32079.c981295973@nixpkgs.nixlore.dev>
In-Reply-To: <32079@nixpkgs.nixlore.dev>
References: <32079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32079#issuecomment-981295973
X-GitHub-Login: loganbnielsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm new to how this works but my issue seems similar so I think here is a reasonable place to ask.

I downloaded `cairomm-1.16.1` and am trying to run `examples/text/text-rotate.cc`. I added the `data` folder  to a (newly created) `PKG_CONFIG_PATH` environment variable.

When I run
```
g++ `pkg-config --cflags --libs cairomm-1.16` examples/text/text-rotate.cc "
```

I get:

`fatal error: cairommconfig.h: No such file or directory`

Any suggestions?
