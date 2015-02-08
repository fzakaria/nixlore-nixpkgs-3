From: "boronine" <boronine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change download URL for IDEA editor
Date: Sun, 08 Feb 2015 06:56:43 +0000
Message-ID: <6211.c73399679@nixpkgs.nixlore.dev>
In-Reply-To: <6211@nixpkgs.nixlore.dev>
References: <6211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6211#issuecomment-73399679
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, in this case https wouldn't add much. It looks like because their physical download servers don't support https, they have to do a 302 redirect, as opposed to a simpler CNAME redirect for http.

Regarding the main issue, I managed to reproduce it on first try:

```
trying http://download-ln.jetbrains.com/idea/ideaIC-14.0.3.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  182M    0  182M    0     0   704k      0 --:--:--  0:04:25 --:--:--  700k
output path ‘/nix/store/g7qlvy5kwafdzgk98ghqfyhbw03vx1c6-ideaIC-14.0.3.tar.gz’ should have sha256 hash ‘01wcpzdahkh3li2l3k2bgirnlp7hdxk9y1kyrxc3d9d1nazq8wqn’, instead has ‘04g0l5vmld9vd34vy7yd4nf9iywh8vqmb7m3rw7abbzb7ggi3hwv’
```

And after some fiddling around, I figured out what the deal is. If you gunzip both the expected and the unexpected file, you get an identical tarball. 

```
[alexei@nixos:~]$ sha256sum idea-correct/ideaIC-14.0.3.tar.gz
167384bfb2a1a53658cf7e069f666ff05c6a737c4bcc4145a4034ea8dabf8c07  idea-correct/ideaIC-14.0.3.tar.gz
[alexei@nixos:~]$ gunzip idea-correct/ideaIC-14.0.3.tar.gz --stdout | sha256sum 
8146407310511acbe68b19a8f6eb1ce4139ae7892293422f82e473092eba6f74  -


[alexei@nixos:~]$ sha256sum /nix/store/g7qlvy5kwafdzgk98ghqfyhbw03vx1c6-ideaIC-14.0.3.tar.gz
9bc311df3bebafa50ecfa39e55f14690fb989c25cd1fbfc9683b355a77a1e011  /nix/store/g7qlvy5kwafdzgk98ghqfyhbw03vx1c6-ideaIC-14.0.3.tar.gz
[alexei@nixos:~]$ gunzip --stdout /nix/store/g7qlvy5kwafdzgk98ghqfyhbw03vx1c6-ideaIC-14.0.3.tar.gz | sha256sum 
8146407310511acbe68b19a8f6eb1ce4139ae7892293422f82e473092eba6f74  -
```

So it looks like the unexpected file was encoded with a different gzip version. For some reason I can't reproduce the unexpected download using plain wget or curl, it always gives me the correct file. And yet, Nix insists on downloading the incorrect one.

I'm going to guess that it's some obscure caching issue or some evil proxy somewhere. Switching from `download-ln.jetbrains.com` to `download.jetbrains.com` does seem to fix the issue, and since JetBrains provides the `.sha256` file on `download.jetbrains.com` we can blame it on them if the issue comes up again :wink:
