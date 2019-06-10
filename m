From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minecraft-overviewer: init at 0.14.40
Date: Mon, 10 Jun 2019 18:05:57 +0000
Message-ID: <62949.c500519869@nixpkgs.nixlore.dev>
In-Reply-To: <62949@nixpkgs.nixlore.dev>
References: <62949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62949#issuecomment-500519869
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built and tested locally and it mostly works fine, but generating a map ends with this error:
```
at@ra:/mnt/S/gaming-C/Users/jc/AppData/Roaming/.minecraft/saves# overviewer.py The\ New\ World ~/trash/outdir2
2019-06-10 18:00:06  Welcome to Minecraft Overviewer!
2019-06-10 18:00:06  Generating textures...
2019-06-10 18:00:14  Preprocessing...
2019-06-10 18:00:23  Rendering 851 total tiles.
 98% [=================================================================================================================================================================================================================================================================================================================     ] 838 29.82t/s eta 00h 00m 00s
2019-06-10 18:00:51  Rendering complete!
2019-06-10 18:00:52 E An error has occurred. This may be a bug. Please let us know!
See http://docs.overviewer.org/en/latest/index.html#help

This is the error that occurred:
Traceback (most recent call last):
  File "/nix/store/cfspf430rxckh9hyi35404cxg8rp31ad-minecraft-overviewer-0.13.90/bin/.overviewer.py-wrapped", line 652, in <module>
    ret = main()
  File "/nix/store/cfspf430rxckh9hyi35404cxg8rp31ad-minecraft-overviewer-0.13.90/bin/.overviewer.py-wrapped", line 588, in main
    assetMrg.finalize(tilesets)
  File "/nix/store/cfspf430rxckh9hyi35404cxg8rp31ad-minecraft-overviewer-0.13.90/lib/python2.7/site-packages/overviewer_core/assetmanager.py", line 94, in finalize
    self._output_assets(tilesets, False)
  File "/nix/store/cfspf430rxckh9hyi35404cxg8rp31ad-minecraft-overviewer-0.13.90/lib/python2.7/site-packages/overviewer_core/assetmanager.py", line 171, in _output_assets
    self.output_noconfig()
  File "/nix/store/cfspf430rxckh9hyi35404cxg8rp31ad-minecraft-overviewer-0.13.90/lib/python2.7/site-packages/overviewer_core/assetmanager.py", line 179, in output_noconfig
    mirror_dir(global_assets, self.outputdir, capabilities=self.fs_caps)
  File "/nix/store/cfspf430rxckh9hyi35404cxg8rp31ad-minecraft-overviewer-0.13.90/lib/python2.7/site-packages/overviewer_core/files.py", line 101, in mirror_dir
    shutil.copy(os.path.join(src, entry), os.path.join(dst, entry))
  File "/nix/store/9yi3j41iwz045cn8h6brghi3lzsd886k-python-2.7.16/lib/python2.7/shutil.py", line 139, in copy
    copyfile(src, dst)
  File "/nix/store/9yi3j41iwz045cn8h6brghi3lzsd886k-python-2.7.16/lib/python2.7/shutil.py", line 97, in copyfile
    with open(dst, 'wb') as fdst:
IOError: [Errno 13] Permission denied: '/home/at/trash/outdir2/bed.png'
```
Perhaps this happens because `/nix/store/cfspf430rxckh9hyi35404cxg8rp31ad-minecraft-overviewer-0.13.90/lib/python2.7/site-packages/overviewer_core/data/web_assets/bed.png` is read-only and overviewer expects to be able to copy it to the output folder, then overwrite the (r--r--r--) copy?
