From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring St in /etc/nixos/configuration.nix
Date: Mon, 27 Feb 2017 19:51:33 +0000
Message-ID: <23200.c282832463@nixpkgs.nixlore.dev>
In-Reply-To: <23200@nixpkgs.nixlore.dev>
References: <23200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23200#issuecomment-282832463
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks a bit unexpected to me (so maybe a bug?), but try this:

```
st.override { conf = builtins.readFile ./st-config.h; }
```
