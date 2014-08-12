From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling freetype inside fonts makes everything go into infinite loop somewhere.
Date: Tue, 12 Aug 2014 07:58:05 +0000
Message-ID: <3515.c51884324@nixpkgs.nixlore.dev>
In-Reply-To: <3515@nixpkgs.nixlore.dev>
References: <3515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3515#issuecomment-51884324
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely, I just hit it with fonts that I know were working before. 

```
      source-han-sans-japanese
      source-han-sans-korean
      source-han-sans-simplified-chinese
      source-han-sans-traditional-chinese
```

However I can't reproduce it reliably or at all. I had it not happen with just `source-han-sans-traditional-chinese` commented out and the had it happen with it enabled but if I try to get it to happen again, it doesn't. At some rebuild it might take a while for application to spin up but it does. Perhaps there's some deeper bug here which was merely exposed by the `freetype` thing. Currently all those fonts are enabled and it's not happening so I have no idea what's going on. I just don't want to rebuild one day and be cut off from terminals.
