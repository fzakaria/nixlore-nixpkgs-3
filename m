From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] isso: module & init at 0.9.10 WIP
Date: Sun, 17 Jul 2016 17:38:14 +0000
Message-ID: <13587.c233193842@nixpkgs.nixlore.dev>
In-Reply-To: <13587@nixpkgs.nixlore.dev>
References: <13587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13587#issuecomment-233193842
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Umlauts are fine when i use it in [Nikola](https://getnikola.com/), maybe an encoding problem in your simple example website.

Your config works also without the container and then the comments are persistent and every restart works!

The difference of our configs is:

your working config:

```
      otherConfig = {
        server.listen = "http://localhost:9001";
      };
```

my try:

```
otherConfig = { server = { listen = "localhost:9090"; }; };
```

the error was the missing `http://`!

please change that in the example of the module:
`Example: { general = { log-file = "/var/lib/isso/isso.log"; } ; server = { listen = "localhost:8080"; } ; }`

my whole config: https://github.com/davidak/nixos-config/commit/c8b6443b90bf9e073f662ec14946acf84a176455
