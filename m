From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3: add `configFile` to enable cutom configuration locations
Date: Fri, 30 Jun 2017 08:37:10 +0000
Message-ID: <26983.c312210045@nixpkgs.nixlore.dev>
In-Reply-To: <26983@nixpkgs.nixlore.dev>
References: <26983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26983#issuecomment-312210045
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This forces a rebuild of i3 every time you change the config, which feels suboptimal. A better way would be to have an `i3WithConfig`, so you could do:

```
  i3 = i3WithConfig ./path/to/i3/config
```

`i3WIthConfig` would be separate from `i3` and would only do the wrapping.
