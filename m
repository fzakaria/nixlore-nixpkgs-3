From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love_11: 11.1 -> 11.2
Date: Tue, 18 Dec 2018 15:30:58 +0000
Message-ID: <52207.c448260476@nixpkgs.nixlore.dev>
In-Reply-To: <52207@nixpkgs.nixlore.dev>
References: <52207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52207#issuecomment-448260476
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the problem might be with `nix-prefetch-url` and not them changing the source. Can anyone else confirm this output using https://github.com/NixOS/nixpkgs/commit/5256cb8353c120e7507aecb579ec60441fa9bfa9?

```
[ryantm@home1:~/p/nixpkgs]$ nix-build -A love_11.src
these paths will be fetched (2.64 MiB download, 14.25 MiB unpacked):
  /nix/store/fg2hz90z5bc773gpsx4gfxn3l6fl66nw-source
copying path '/nix/store/fg2hz90z5bc773gpsx4gfxn3l6fl66nw-source' from 'https://cache.nixos.org'...
/nix/store/fg2hz90z5bc773gpsx4gfxn3l6fl66nw-source
[ryantm@home1:~/p/nixpkgs]$ nix-prefetch-url -A love_11.src
unpacking...
path is '/nix/store/5v19bw7fggsfd3jx38qdl7i0xw3gy2mg-source'
0bp22mzkjy48gncj5vm9b7whzrggcbs5pd4cnb6k8jpl9j02dhdv
```
