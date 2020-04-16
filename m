From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix: ulauncher paths finding
Date: Thu, 16 Apr 2020 03:09:46 +0000
Message-ID: <85350.c614390259@nixpkgs.nixlore.dev>
In-Reply-To: <85350@nixpkgs.nixlore.dev>
References: <85350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85350#issuecomment-614390259
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just now I was just trying to figure out how that fancy filtering works in the old version and why didn't it worked before and noticed:
```
+                # Get path that isn't in the /nix/store so they don't get hardcoded into configs
+                if not dir.startswith("/nix/store/")
```

that's the main change, in my code this part is inverted and is necessary for application to work
