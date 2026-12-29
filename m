From: "socatlolmeow" <socatlolmeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftmusic: 1.7.0 -> 1.8.0
Date: Tue, 29 Dec 2026 19:10:37 +0000
Message-ID: <607686.c8196792357@nixpkgs.nixlore.dev>
In-Reply-To: <607686@nixpkgs.nixlore.dev>
References: <607686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607686#issuecomment-8196792357
X-GitHub-Login: socatlolmeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229191037.vC8TC-qUzCuObqXG_ZTaVYF4bjE0IM4iD_dUgOVKTaY@z>

Can't we just do something like this?
```
postInstall = ''
  wrapProgram $out/bin/drift \
    --prefix PATH : ${lib.makeBinPath [ mpv yt-dlp ]}

  installShellCompletion --cmd drift \
    --bash <($out/bin/drift --completions bash) \
    --zsh <($out/bin/drift --completions zsh) \
    --fish <($out/bin/drift --completions fish)
'';

```
