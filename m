From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Mindforger-1.48
Date: Tue, 20 Nov 2018 22:19:43 +0000
Message-ID: <50851.c440449840@nixpkgs.nixlore.dev>
In-Reply-To: <50851@nixpkgs.nixlore.dev>
References: <50851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50851#issuecomment-440449840
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dtzWill Thanks! How `.desktop` can be fixed?

Something like:
```
substituteInPlace path-to-it.desktop --replace /usr "$out"
```

Maybe?

I would expect it's just hard-coded so it can be done during postPatch -- which is nice to see if it's fixed without needing to build first :D.
