From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Wed, 11 Sep 2019 17:40:20 +0000
Message-ID: <62137.c530487203@nixpkgs.nixlore.dev>
In-Reply-To: <62137@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#issuecomment-530487203
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar happy to once can confirm this issue is fixed. I just followed the exact same steps as you but video did not work. I'm also on NixOS unstable with sandboxing enabled.
```
❯ mkdir ~/Downloads/pympress

❯ cd ~/Downloads/pympress

❯ wget https://open-science.s3-us-west-2.amazonaws.com/pdfvid/bayesian_opt.mp4

❯ wget https://open-science.s3-us-west-2.amazonaws.com/pdfvid/video.pdf

❯ cd ~/code/nixpkgs

❯ git checkout origin/pympress

❯ nix-build -A pympress       
these derivations will be built:
  /nix/store/pq8b4ysjavk8sfxyv5scydqxnx9arjwg-pympress-1.2.0.drv
building '/nix/store/pq8b4ysjavk8sfxyv5scydqxnx9arjwg-pympress-1.2.0.drv'...
[...]
/nix/store/wxhipgsg3qg0fajad28zv9rji76s7jb9-pympress-1.2.0

❯ result/bin/pympress ~/Downloads/pympress/video.pdf 
^C

❯ cat /tmp/pympress.log                             
ERROR:pympress.media_overlay:Video support using VLC is disabled.
Traceback (most recent call last):
  File "/nix/store/wxhipgsg3qg0fajad28zv9rji76s7jb9-pympress-1.2.0/lib/python3.7/site-packages/pympress/media_overlay.py", line 548, in <module>
    VLCVideo._instance = vlc.Instance(vlc_opts)
  File "/nix/store/7iidq681h2rm15xs4jci02dc4f60184n-python3.7-python-vlc-3.0.6109/lib/python3.7/site-packages/vlc.py", line 1821, in __new__
    return libvlc_new(len(args), args)
  File "/nix/store/7iidq681h2rm15xs4jci02dc4f60184n-python3.7-python-vlc-3.0.6109/lib/python3.7/site-packages/vlc.py", line 4618, in libvlc_new
    ctypes.c_void_p, ctypes.c_int, ListPOINTER(ctypes.c_char_p))
  File "/nix/store/7iidq681h2rm15xs4jci02dc4f60184n-python3.7-python-vlc-3.0.6109/lib/python3.7/site-packages/vlc.py", line 280, in _Cfunction
    raise NameError('no function %r' % (name,))
NameError: no function 'libvlc_new'
```
