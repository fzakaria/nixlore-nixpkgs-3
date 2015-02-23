From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplify (and fix) settings for transmission module
Date: Mon, 23 Feb 2015 18:17:31 +0000
Message-ID: <6540.c75599151@nixpkgs.nixlore.dev>
In-Reply-To: <6540@nixpkgs.nixlore.dev>
References: <6540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6540#issuecomment-75599151
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's this error at startup:

```
Couldn't save temporary file "/nix/store/4sbdg08sfx8c4j9ybqcx270xsf0pn4w5-settings.json.tmp.GXcVD8": Read-only file system (variant.c:1227)`
```

I've tried changing some settings through the webUI, and they are correctly taken into account for the current session, but are reset when the service restarts, as you suggested.
This behavior complies with the configuration reproducibility principle of NixOS and I think it should be considered a feature rather than a bug.
