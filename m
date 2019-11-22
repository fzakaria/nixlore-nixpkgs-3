From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-smi only reporting 3/4 GPUs while Ubuntu reports 4/4 GPUs
Date: Fri, 22 Nov 2019 06:21:19 +0000
Message-ID: <73804.c557406893@nixpkgs.nixlore.dev>
In-Reply-To: <73804@nixpkgs.nixlore.dev>
References: <73804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-557406893
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to change back `xserver.videoDrivers = [ "intel" "nvidia" ];` in order to even get the `nvidia-smi` command.

Also the `xserver` keeps failing, and I have took a video of the actual log taken from `journalctl` of `display-manager.service`. No matter what it keeps failing.

In the video, the error starts at:

```
(II) Module "ramdac" already built-in
(EE) No devices detected.
(EE)
Fatal server error:
(EE) no screens found(EE)
(EE)
Please consult the The X.Org Foundation support at http://wiki.x.org for help.
(EE) Pleas also check the log file at "/dev/null" for additional information
(EE)
(EE) Server terminated with error (1). Closing log file
```

Can't attach video, so here are screen shots of the relevant parts:

![vlcsnap-2019-11-22-17h20m31s779](https://user-images.githubusercontent.com/640797/69402619-7b910a80-0d4c-11ea-8641-a055fa02e1e0.png)

Also I found this issue with `No monitor specified for screen "Screen-intel[0]"` and `No monitor specified for screen "Screen-nvidia[0]"`, not sure if this is a problem as well, if that means we need to specify a default monitor for intel, and not for nvidia:

![vlcsnap-2019-11-22-17h22m02s733](https://user-images.githubusercontent.com/640797/69402729-d0348580-0d4c-11ea-9127-e0cc0c207e25.png)
