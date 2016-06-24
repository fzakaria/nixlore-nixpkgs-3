From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Solve GConf errors when running GNOME applications
Date: Fri, 24 Jun 2016 01:14:04 +0000
Message-ID: <13287.c228231293@nixpkgs.nixlore.dev>
In-Reply-To: <13287@nixpkgs.nixlore.dev>
References: <13287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13287#issuecomment-228231293
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a15fa4533c929375ec226fe0b6213099af063ebe, the 2nd line added to `configuration.nix` needs to be:

```
   services.dbus.packages = [ pkgs.gnome.GConf.out ];
```

(I tried to create a wiki account to make the edit, but I don't have permissions.)
