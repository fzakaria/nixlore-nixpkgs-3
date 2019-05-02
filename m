From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.6.6 -> 0.6.7
Date: Thu, 02 May 2019 18:42:43 +0000
Message-ID: <60769.c488785555@nixpkgs.nixlore.dev>
In-Reply-To: <60769@nixpkgs.nixlore.dev>
References: <60769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60769#issuecomment-488785555
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build for me:
```
$ nix build --no-link --keep-going --max-jobs 8 --option build-use-sandbox true -f /home/zoid/.cache/nix-review/pr-60769/build.nix
hash mismatch in fixed-output derivation '/nix/store/6r6k2hw1lax5zisjlgcbzcy2srmlzmx8-node_modules':
  wanted: sha256:0ifk0fzw4zhi4195jlmiq5k57bdmf912372r4bwa4z500wipikq3
  got:    sha256:0qsgr8cq81yismal5sqr02skakqpynwwzk5s98dr5bg91y361fgy
cannot build derivation '/nix/store/nphslij4mwc175vl1bpws6h2bk6vdg6b-rambox-bare-0.6.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qgvb3cydq6bqknlq52p1aj10iwi5sb0z-Rambox.desktop.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r167x3rxg3wwxqzm70lh4rqc8g7dxyvw-rambox-0.6.7.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wbf026q52yvkfvkvh395kkdypy0px3fp-env.drv': 1 dependencies couldn't be built
``````
