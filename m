From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Lua/luarocks packaging improvements
Date: Thu, 20 Jun 2019 12:58:00 +0000
Message-ID: <63108.c504015507@nixpkgs.nixlore.dev>
In-Reply-To: <63108@nixpkgs.nixlore.dev>
References: <63108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63108#issuecomment-504015507
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin looks like this is an [upstream issue](https://issues.prosody.im/1375). Based on some investigating, it looks like [this](https://matthewwild.co.uk/projects/luaexpat/) is the current official (?) upstream for luaexpat, and is what most distros are using.

The 1.3.0 tarball from there has the same SHA256 as the 1.3.0 tarball in the luaexpat-1.3.0-1 luarock, so I'll make a PR to downgrade to that for now. Longer term, we'll see how things go on the prosody issue tracker for it (I'm subscribed to it now).

In the mean-time, you can override `luaexpat` that prosody is using on your system like so:
```nix
{
  nixpkgs.overlays = [
    (self: super: {
      prosody = super.prosody.override {
        luaexpat = pkgs.luaPackages.luaexpat.override({
          version = "1.3.0-1";

          src = pkgs.fetchurl {
            url    = https://luarocks.org/luaexpat-1.3.0-1.src.rock;
            sha256 = "15jqz5q12i9zvjyagzwz2lrpzya64mih8v1hxwr0wl2gsjh86y5a";
          };
        });
      };
    })
  ];
}
```

P.S. It would have been very useful to mention you wrote NixOS tests for prosody + mysql *when you mentioned the luadbi-mysql issue* :P. Could have saved me a bit of time writing a minimal one to test the fix.
