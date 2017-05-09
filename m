From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Tue, 09 May 2017 13:58:36 +0000
Message-ID: <25274.c300173047@nixpkgs.nixlore.dev>
In-Reply-To: <25274@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#issuecomment-300173047
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python plugin needs some python libraries on its path. I think the right solution would be to allow passing in a python environment as created by `python3.withPackages`, but I'm not sure how best to expose this. @garbas do you have any ideas for what a nice way to do this would look like? Some ideas so far…

```nix
weechat.override { configure = {
  plugins = ["python"];
  environment = {
      PYTHON_HOME = python.withPackages (ps: with ps; [pycrypto dbus-python]);
  };
};}
```
But I'm not really sure if this is a nice way to do it, particularly because it relies on "magical" values so much. It would be nicer if it could somehow be included in the plugins attribute, something like

```nix
weechat.override { configure = {
  plugins = available: [
    (available.python.withPackages (ps: with ps; [pycrypto python-dbus]))
  ];
};}
```
or even
```nix
weechat.override {
  configure = {availablePlugins, ...}: {
    plugins = [availablePlugins.python.withPackages (ps: with ps; [pycrypto python-dbus])];
  };
}
```

But all of these look rather complicated to use. Any thoughts?
