From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Files: can't show audio/video informations
Date: Wed, 10 Jun 2020 19:49:11 +0000
Message-ID: <53631.c642221034@nixpkgs.nixlore.dev>
In-Reply-To: <53631@nixpkgs.nixlore.dev>
References: <53631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53631#issuecomment-642221034
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for comparison here are closure sizes on recent master:

```
current             - /nix/store/35vj4gkqybfg9z7d8k7n7y86nxsrw25x-nautilus-3.36.2      997.1M
+ good              - /nix/store/2lkimgbdfhx9ksaygilzw8a03a0q9biq-nautilus-3.36.2     1019.0M
+ good + bad        - /nix/store/g89bmy9pyqknwwm94rd3sr1vhy3852kb-nautilus-3.36.2        1.5G 
+ good + bad + ugly - /nix/store/3dj5pals2g2lbx91ix4kzlxnhzibn3gf-nautilus-3.36.2        1.5G 
```

I don't know what would be a good solution / trade off here. 

However at least under the default configuration of the GNOME desktop (Pantheon too) the whole lot is pulled in anyway via `rygel` so adding them to Nautilus wouldn't make any difference in terms of closure size.
