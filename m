From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dwarf Fortress updates
Date: Sat, 23 Jan 2016 18:48:16 +0000
Message-ID: <12339.c174211661@nixpkgs.nixlore.dev>
In-Reply-To: <12339@nixpkgs.nixlore.dev>
References: <12339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12339#issuecomment-174211661
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One last thing to follow up on, since we were discussing it earlier in the thread: the possibility of a config item for theme. I did like how I was able to have:

```
dwarfFortress = {
  enableDFHack = true;
  theme = "phoebus";
};
```

It would still be possible with a set that maps the string to a package, e.g. `themePkgsByName = { "phoebus" = phoebus-theme }`, right? Then we could set the actual theme to whatever the value is, given the key that is the config item.

But if this is too complex for your taste, I understand.
