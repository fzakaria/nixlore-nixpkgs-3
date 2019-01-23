From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In firefox-devedition-bin, no-auto-update policy doesn't appear
Date: Wed, 23 Jan 2019 05:16:04 +0000
Message-ID: <54477.c456673331@nixpkgs.nixlore.dev>
In-Reply-To: <54477@nixpkgs.nixlore.dev>
References: <54477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54477#issuecomment-456673331
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try using `firefox-devedition` not `firefox`. 

I'm unable to reproduce on my system. Firefox 65.0b3 not installed via nix-env.

The distribution files are part of the unwrapped package. Not the wrapped package. Similarly, the command should be  `firefox-devedition` and not `firefox`. Confusingly, `firefox` is the unwrapped executable. 

Which, I think, should not be added to the env as it's rarely the right choice. Unless the non devedition firefox package is also installed. In which case I think it's then the wrapped non-devedition executable. 

~~~
ll /nix/store/2z5r55hl8075nfm4i6p9qa8x1m5i4say-firefox-devedition-bin-unwrapped-65.0b3/lib/firefox-bin-65.0b3/distribution/
total 1
lrwxrwxrwx 2 root root 73 Dec 31  1969 policies.json -> /nix/store/4q0jl96ll6vqng3mrh4fxags4n3w48as-no-update-firefox-policy.json
~~~
