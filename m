From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nikola don't build on darwin
Date: Mon, 27 Nov 2017 06:41:11 +0000
Message-ID: <32087.c347092002@nixpkgs.nixlore.dev>
In-Reply-To: <32087@nixpkgs.nixlore.dev>
References: <32087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32087#issuecomment-347092002
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose the issue is in nix packaging of doit. In setup.py https://github.com/pydoit/doit/blob/master/setup.py#L76

```
      extras_require={
          ':sys.platform == "darwin"': ['macfsevents'],
          ':sys.platform == "linux"': ['pyinotify'],
},
```

So, nix derivation of doit should use pyinotify build input for linux and macfsevents build input for darwin. However, I couldn't find macfsevents packaged for nix. But I suppose that would fix the issue, if I understood correctly.
