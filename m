From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Wed, 04 Sep 2019 20:26:16 +0000
Message-ID: <62137.c528071242@nixpkgs.nixlore.dev>
In-Reply-To: <62137@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#issuecomment-528071242
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar ah thanks for that, and for the continued help! I'm away from my NixOS box on a poor internet connection, so I'll dive back in on this in a week or so. My recollection is I see the same error you report. Additional info is available in the log file `/tmp/pympress.log`, which shows this error:
```
ERROR:pympress.media_overlay:Video support using VLC is disabled.
Traceback (most recent call last):
  File "/nix/store/56fpikjys6a693qfvsrqnhh8cc40vhxh-pympress-1.2.0/lib/python3.7/site-packages/pympress/media_overlay.py", line 548, in <module>
    VLCVideo._instance = vlc.Instance(vlc_opts)
  File "/nix/store/dsm2g8w0vmih9piz8znzbkygy8im4w96-python3.7-python-vlc-3.0.6109/lib/python3.7/site-packages/vlc.py", line 1821, in __new__
    return libvlc_new(len(args), args)
  File "/nix/store/dsm2g8w0vmih9piz8znzbkygy8im4w96-python3.7-python-vlc-3.0.6109/lib/python3.7/site-packages/vlc.py", line 4618, in libvlc_new
    ctypes.c_void_p, ctypes.c_int, ListPOINTER(ctypes.c_char_p))
  File "/nix/store/dsm2g8w0vmih9piz8znzbkygy8im4w96-python3.7-python-vlc-3.0.6109/lib/python3.7/site-packages/vlc.py", line 280, in _Cfunction
    raise NameError('no function %r' % (name,))
NameError: no function 'libvlc_new'
```
Which suggests that python-vlc is not finding VLC for some reason. Perhaps this is why it works (read: video plays on click) for me in `nix-shell`: I have vlc installed.
