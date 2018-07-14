From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 14 Jul 2018 14:15:57 +0000
Message-ID: <42807.c405026349@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-405026349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=ac7c2aa3-364e-4ce7-b354-66f1c84a8d83)

Attempted: python3.pkgs.onnx

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.onnx

Partial log (click to expand)
```
    self.distribution.run_command(command)
  File "/nix/store/bypq8sfxwrzn5c9zpa03vif4vb8ly2kk-python3-3.6.5/lib/python3.6/distutils/dist.py", line 974, in run_command
    cmd_obj.run()
  File "setup.py", line 196, in run
    subprocess.check_call(build_args)
  File "/nix/store/bypq8sfxwrzn5c9zpa03vif4vb8ly2kk-python3-3.6.5/lib/python3.6/subprocess.py", line 291, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/34di6wjr2n7xdczbf2p43ggbxlcrzwwx-cmake-3.11.2/bin/cmake', '--build', '.', '--', '-j', '96']' returned non-zero exit status 2.
builder for '/nix/store/bnvfc0vbdm4b19qhpkdfijcjdycmyk0a-python3.6-onnx-1.2.2.drv' failed with exit code 1
error: build of '/nix/store/bnvfc0vbdm4b19qhpkdfijcjdycmyk0a-python3.6-onnx-1.2.2.drv' failed
```
