From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver Failure on GeForce GTX 1050 Ti
Date: Sat, 11 Aug 2018 00:57:37 +0000
Message-ID: <44284.c412239640@nixpkgs.nixlore.dev>
In-Reply-To: <44284@nixpkgs.nixlore.dev>
References: <44284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44284#issuecomment-412239640
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So started to mess around with bumblebee again (since Nvidia PRIME had noticeable delay for me compared to the iGPU) and got it to "work" (considered a win for me since it uses less power than Nvidia PRIME, ~5W less compared to it, with powertop ~7-8W, measured (cough approximated) idle). The approach I used is outlined in the second option in the specific comment [here](https://github.com/Bumblebee-Project/bbswitch/issues/140#issuecomment-403306682). I can't seem to disable the graphics card on boot even though `lsmod` shows no output of any of the Nvidia drivers (open or closed) being loaded and `modprobe -r` on the drivers after they are loaded doesn't turn them off either.

Some specifics on my current setup
Nvidia driver version: 390.77 (396.51 seems to have some DRM problems)
`uname -r`: `4.18.0-rc8`

Keep in mind `powerManagement.powertop.enable` should be false (default value).

```nix
{
  hardware = {
    bumblebee = {
      enable = true;
      pmMethod = "none";
    };
  };

  # Not sure if this is needed
  # Probably was when I initially started testing it, not sure now
  services = {
    xserver = {
      videoDrivers = [
        "modesetting"
      ];
    };
  };
}
```

Though if you really want to use `powertop`, you can use the following (taken from [here](https://forum.manjaro.org/t/problem-with-bumblebee-and-powertop/31423/7))
```shell
optirun glxgears &
nix-shell -p powertop --run 'sudo powertop --auto-tune'
pgrep glxgears | xargs kill
```

EDIT: Funny enough, using the workaround for `powertop --auto-tune` lets `modprobe -r $(lsmod | grep 'nvidia ' | awk '{print $4}') nvidia` work correctly (though the default is still bad so it should be the first thing you run after logging in) and I now get comparable battery consumption (~10W idle) though it is still ~2W higher which I will kindly attribute (which probably isn't due to) decreasing the interval to 0.1 from 0.5 in polybar.
