From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dwarf Fortress updates
Date: Wed, 20 Jan 2016 12:43:13 +0000
Message-ID: <12339.c173193429@nixpkgs.nixlore.dev>
In-Reply-To: <12339@nixpkgs.nixlore.dev>
References: <12339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12339#issuecomment-173193429
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a1russell Oh, we misunderstood each other -- I just wanted to convey the type of the resulting option. Sorry!

I don't know any better way to do this though -- we may indeed add `enablePhoebus` flag but

```
dwarf-fortress.override {
  enablePhoebus = true;
}
```

doesn't seem much better to me than

```
dwarf-fortress.override {
  theme = dwarf-fortress-packages.phoebus-theme;
}
```

and I expect we would have more themes in future (Ironhand, for example).

Regarding usage of files -- this is perfectly acceptable behavior, we do this in several places, mostly in NixOS for various configuration files.

I'll fix `dwarf-fortress-init.in` name, thanks for spotting!
