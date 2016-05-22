From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Users can't run "nix-collect-garbage -d" any more
Date: Sun, 22 May 2016 17:32:01 +0000
Message-ID: <6244.c220844966@nixpkgs.nixlore.dev>
In-Reply-To: <6244@nixpkgs.nixlore.dev>
References: <6244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6244#issuecomment-220844966
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine here on NixOS 16.03 (and master):

```
user $ nix-collect-garbage -d
....
deleting ‘/nix/store/39a4qg7panfzf0358wap5by647f7d2g9-tornado-4.2.1.tar.gz’
deleting ‘/nix/store/7mylnkgyrssi9rj5ccv6s7ai8kf9rfl8-xsession.drv’
deleting ‘/nix/store/trash’
deleting unused links...
note: currently hard linking saves -64.49 MiB
1569 store paths deleted, 2023.29 MiB freed
[successful exit status]
```

(I don't remember if I've ever had transient errors.)

I think we should close this issue for now.
