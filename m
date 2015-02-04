From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add uWSGI application server
Date: Wed, 04 Feb 2015 21:51:41 +0000
Message-ID: <5277.c72947311@nixpkgs.nixlore.dev>
In-Reply-To: <5277@nixpkgs.nixlore.dev>
References: <5277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5277#issuecomment-72947311
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can look at it as a way for you to write

```
python2Packages = args: with args; [ pkg1 pkg2 ];
```

instead of

```
python2Packages =
  let args = pkgs.python2Packages.override {
    python = pkgs.uwsgi.python2;
    self = args;
  };
  in with args; [ pkg1 pkg2 ];
```

or (unsafe! we don't know if uwsgi was built with the same Python as default!)

```
python2Packages = with pkgs.python2Packages; [ pkg1 pkg2 ];
```
