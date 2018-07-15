From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sun, 15 Jul 2018 10:05:48 +0000
Message-ID: <42807.c405080500@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-405080500
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 2 works fine now. However, Python 3 is failing. That's also what I can reproduce locally:
```
/build/onnx-1.2.2/tools/protoc-gen-mypy.py: program not found or is not executable
--mypy_out: protoc-gen-mypy: Plugin failed with status code 1.
make[2]: *** [CMakeFiles/gen_onnx_proto.dir/build.make:62: onnx/onnx.pb.cc] Error 1
make[1]: *** [CMakeFiles/Makefile2:100: CMakeFiles/gen_onnx_proto.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 327, in <module>
    'backend-test-tools = onnx.backend.test.cmd_tools:main',
  File "/nix/store/cgsn3d8rq42ijdk3z6lygkrx02msfhiv-python3.6-bootstrapped-pip-10.0.1/lib/python3.6/site-packages/setuptools/__init__.py", line 129, in setup
    return distutils.core.setup(**attrs)
  File "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/distutils/core.py", line 148, in setup
    dist.run_commands()
  File "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/distutils/dist.py", line 955, in run_commands
    self.run_command(cmd)
  File "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/distutils/dist.py", line 974, in run_command
    cmd_obj.run()
  File "/nix/store/cgsn3d8rq42ijdk3z6lygkrx02msfhiv-python3.6-bootstrapped-pip-10.0.1/lib/python3.6/site-packages/wheel/bdist_wheel.py", line 202, in run
    self.run_command('build')
  File "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/distutils/cmd.py", line 313, in run_command
    self.distribution.run_command(command)
  File "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/distutils/dist.py", line 974, in run_command
    cmd_obj.run()
  File "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/distutils/command/build.py", line 135, in run
    self.run_command(cmd_name)
  File "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/distutils/cmd.py", line 313, in run_command
    self.distribution.run_command(command)
  File "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/distutils/dist.py", line 974, in run_command
    cmd_obj.run()
  File "setup.py", line 202, in run
    self.run_command('cmake_build')
  File "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/distutils/cmd.py", line 313, in run_command
    self.distribution.run_command(command)
  File "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/distutils/dist.py", line 974, in run_command
    cmd_obj.run()
  File "setup.py", line 196, in run
    subprocess.check_call(build_args)
  File "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/subprocess.py", line 291, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/mljc13j342vgznm1wcdpp23pbhv4nnbm-cmake-3.11.2/bin/cmake', '--build', '.', '--', '-j', '4']' returned non-zero exit status 2.
builder for '/nix/store/rxjlrxfyisxwaz1rsv0svl563z5fy5d9-python3.6-onnx-1.2.2.drv' failed with exit code 1
error: build of '/nix/store/rxjlrxfyisxwaz1rsv0svl563z5fy5d9-python3.6-onnx-1.2.2.drv' failed
```
> By the way, how do we determine the exact commit the Bot uses as base for applying PR ?

It's simply the most recent commit on master.
