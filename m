From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel ist stuck, hydra eval fails (too many heap sections)
Date: Thu, 17 May 2018 10:43:16 +0000
Message-ID: <40456.c389824387@nixpkgs.nixlore.dev>
In-Reply-To: <40456@nixpkgs.nixlore.dev>
References: <40456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40456#issuecomment-389824387
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone appears to have changed memory parameters (but no idea who did what exactly):
After succeding once, the next eval  of `nixos:trunk-combined` failed with
```
hydra-eval-jobs returned exit code 1:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory
```

I guess our Hydra infrastructure needs a RAM upgrade after all....
