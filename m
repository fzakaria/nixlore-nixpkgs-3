From: "thomas-morgan" <thomas-morgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supercollider: scsynth crashes immediately
Date: Tue, 14 Aug 2018 02:27:40 +0000
Message-ID: <44946.c412732764@nixpkgs.nixlore.dev>
In-Reply-To: <44946@nixpkgs.nixlore.dev>
References: <44946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44946#issuecomment-412732764
X-GitHub-Login: thomas-morgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evidently the problem was this environmental variable setting I had made:

```
SC_PLUGIN_PATH=/run/current-system/sw/lib/SuperCollider/plugins
```

That directory is already loaded once, and its inclusion in `SC_PLUGIN_PATH` results in it being loaded a second time.  That's where the crash happens.
