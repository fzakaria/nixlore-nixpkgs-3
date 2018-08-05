From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Sun, 05 Aug 2018 21:15:27 +0000
Message-ID: <44183.c410548551@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-410548551
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Chiiruno you should be able to use the current mesa just by deleting your cache.  To be clear, that's:

```
sudo rm -rf /root/.cache/mesa_shader_cache
rm -rf ~/.cache/mesa_shader_cache
```

The problem is, you may have to do it whenever you switch to a new version of mesa, even if you just want to go back from 18.1 to your previously working system config with 18.0.  Fixing the cache logic would essentially clear the cache automatically when switching versions.

For anyone hitting this problem, I'd suggest just deleting the cache and moving to 18.1.  Hopefully by time there's another breaking update, we'll have a fix in place.
