From: "aljones15" <aljones15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.tornado fails to build
Date: Thu, 22 Sep 2016 06:11:26 +0000
Message-ID: <14634.c248820744@nixpkgs.nixlore.dev>
In-Reply-To: <14634@nixpkgs.nixlore.dev>
References: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-248820744
X-GitHub-Login: aljones15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting the same error:

running install tests
running test
running egg_info
writing tornado.egg-info/PKG-INFO
writing dependency_links to tornado.egg-info/dependency_links.txt
writing top-level names to tornado.egg-info/top_level.txt
reading manifest file 'tornado.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
no previously-included directories found matching 'docs/build'
warning: no files found matching 'tornado/test/README'
writing manifest file 'tornado.egg-info/SOURCES.txt'
running build_ext
building 'tornado.speedups' extension
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -I/nix/store/qblj6pk8067czq8ya6bfllfvy0mndqjh-python3-3.5.2/include/python3.5m -c tornado/speedups.c -o build/temp.linux-x86_64-3.5/tornado/speedups.o
tornado/speedups.c:44:1: warning: function declaration isn't a prototype [-Wstrict-prototypes]
 PyInit_speedups() {
 ^
gcc -pthread -shared -L/nix/store/slbij3ypl8w60kdyynylmyc6pfc8k4vf-zlib-1.2.8/lib -L/nix/store/rm9fycfaprdr0zmkssmb5rg1g59w82lp-bzip2-1.0.6/lib -L/nix/store/6w0wrgc9yvzk0lncc6wxpdixdmqspp3f-xz-5.2.2/lib -L/nix/store/yb985gphba1kpnjgj9hxvrsfx617kwfb-gdbm-1.11/lib -L/nix/store/2q5hjn9dwng5bxg5z4jm9k459m2nwial-sqlite-3.9.2/lib -L/nix/store/jsz58b7kr9542xi56gfiismyaxj3brpd-db-5.3.28/lib -L/nix/store/nilqh70fcqcansqllvdmghnjl7c2zmiq-readline-6.3p08/lib -L/nix/store/ihkcrpmhw7v8gss4zhdfx5zbvxpan06i-ncurses-5.9/lib -L/nix/store/rd3vkplhbnzrq8fz4p0aqyx0clrdzbzr-openssl-1.0.2h/lib -L/nix/store/sm4rmrcxxppvsszvg8ays5nk3zd9l2n4-tcl-8.6.4/lib -L/nix/store/gxdbh3ax15hnmig0ihaqp3cmhi01dc31-tk-8.6.4/lib -L/nix/store/jcxqplkddl4lj6h9xwd9ydisga8pr7vh-libX11-1.6.3/lib -L/nix/store/5gl06szqj0zss5qhkvgjlz1lwli7m9c0-xproto-7.0.28/lib build/temp.linux-x86_64-3.5/tornado/speedups.o -L/nix/store/qblj6pk8067czq8ya6bfllfvy0mndqjh-python3-3.5.2/lib -lpython3.5m -o /tmp/nix-build-python3.5-tornado-4.2.1.drv-0/tornado-4.2.1/tornado/speedups.cpython-35m-x86_64-linux-gnu.so
Traceback (most recent call last):
  File "nix_run_setup.py", line 6, in <module>
    exec(compile(getattr(tokenize, 'open', open)(**file**).read().replace('\r\n', '\n'), **file**, 'exec'))
  File "setup.py", line 173, in <module>
    **kwargs
  File "/nix/store/qblj6pk8067czq8ya6bfllfvy0mndqjh-python3-3.5.2/lib/python3.5/distutils/core.py", line 148, in setup
    dist.run_commands()
  File "/nix/store/qblj6pk8067czq8ya6bfllfvy0mndqjh-python3-3.5.2/lib/python3.5/distutils/dist.py", line 955, in run_commands
    self.run_command(cmd)
  File "/nix/store/qblj6pk8067czq8ya6bfllfvy0mndqjh-python3-3.5.2/lib/python3.5/distutils/dist.py", line 974, in run_command
    cmd_obj.run()
  File "/nix/store/dhgvhcx4cm5ggvka67gfz8izfd3gd0i6-python3.5m-setuptools-19.4/lib/python3.5/site-packages/setuptools-19.4-py3.5.egg/setuptools/command/test.py", line 159, in run
  File "/nix/store/dhgvhcx4cm5ggvka67gfz8izfd3gd0i6-python3.5m-setuptools-19.4/lib/python3.5/site-packages/setuptools-19.4-py3.5.egg/setuptools/command/test.py", line 140, in with_project_on_sys_path
  File "/nix/store/dhgvhcx4cm5ggvka67gfz8izfd3gd0i6-python3.5m-setuptools-19.4/lib/python3.5/site-packages/setuptools-19.4-py3.5.egg/setuptools/command/test.py", line 180, in run_tests
  File "/nix/store/qblj6pk8067czq8ya6bfllfvy0mndqjh-python3-3.5.2/lib/python3.5/unittest/main.py", line 93, in **init**
    self.parseArgs(argv)
  File "/nix/store/qblj6pk8067czq8ya6bfllfvy0mndqjh-python3-3.5.2/lib/python3.5/unittest/main.py", line 123, in parseArgs
    self._do_discovery([])
  File "/nix/store/qblj6pk8067czq8ya6bfllfvy0mndqjh-python3-3.5.2/lib/python3.5/unittest/main.py", line 228, in _do_discovery
    self.test = loader.discover(self.start, self.pattern, self.top)
  File "/nix/store/qblj6pk8067czq8ya6bfllfvy0mndqjh-python3-3.5.2/lib/python3.5/unittest/loader.py", line 341, in discover
    tests = list(self._find_tests(start_dir, pattern))
  File "/nix/store/qblj6pk8067czq8ya6bfllfvy0mndqjh-python3-3.5.2/lib/python3.5/unittest/loader.py", line 398, in _find_tests
    full_path, pattern, namespace)
  File "/nix/store/qblj6pk8067czq8ya6bfllfvy0mndqjh-python3-3.5.2/lib/python3.5/unittest/loader.py", line 475, in _find_test_path
    tests = self.loadTestsFromModule(package, pattern=pattern)
  File "/nix/store/dhgvhcx4cm5ggvka67gfz8izfd3gd0i6-python3.5m-setuptools-19.4/lib/python3.5/site-packages/setuptools-19.4-py3.5.egg/setuptools/command/test.py", line 38, in loadTestsFromModule
  File "/nix/store/qblj6pk8067czq8ya6bfllfvy0mndqjh-python3-3.5.2/lib/python3.5/unittest/loader.py", line 190, in loadTestsFromName
    return self.loadTestsFromModule(obj)
  File "/nix/store/dhgvhcx4cm5ggvka67gfz8izfd3gd0i6-python3.5m-setuptools-19.4/lib/python3.5/site-packages/setuptools-19.4-py3.5.egg/setuptools/command/test.py", line 38, in loadTestsFromModule
  File "/nix/store/qblj6pk8067czq8ya6bfllfvy0mndqjh-python3-3.5.2/lib/python3.5/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
  File "/tmp/nix-build-python3.5-tornado-4.2.1.drv-0/tornado-4.2.1/tornado/platform/windows.py", line 7, in <module>
    import ctypes.wintypes
  File "/nix/store/qblj6pk8067czq8ya6bfllfvy0mndqjh-python3-3.5.2/lib/python3.5/ctypes/wintypes.py", line 20, in <module>
    class VARIANT_BOOL(ctypes._SimpleCData):
ValueError: _type_ 'v' not supported
builder for ‘/nix/store/lw4dgw03s82khh0x6hv6pysxd7c838ma-python3.5-tornado-4.2.1.drv’ failed with exit code 1
error: build of ‘/nix/store/lw4dgw03s82khh0x6hv6pysxd7c838ma-python3.5-tornado-4.2.1.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
