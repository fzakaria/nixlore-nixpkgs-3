From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: fix file dialog crash
Date: Fri, 16 Nov 2018 20:44:21 +0000
Message-ID: <50450.c439521572@nixpkgs.nixlore.dev>
In-Reply-To: <50450@nixpkgs.nixlore.dev>
References: <50450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50450#issuecomment-439521572
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only broken symlink I'm seeing is to `brave-browser`

```
❯ ls -la                                                                                                                       
lrwxrwxrwx   83 root root 31 Dec  1969 .brave-wrapped -> /nix/store/ibhnf66bx7z3vqc223j9yg0b9mx2x7q3-brave/opt/brave.com/brave/brave-browser
.r-xr-xr-x 1.1k root root 31 Dec  1969 brave
lrwxrwxrwx   34 root root 31 Dec  1969 brave-browser -> /opt/brave.com/brave/brave-browser
```
Btw, just realizing that `name` doesn't have `version` in it :smile:

So we might want to change that to
`name = "brave-${version}"`
