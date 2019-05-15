From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cffi under virtualenv fails to compile
Date: Wed, 15 May 2019 16:17:22 +0000
Message-ID: <11330.c492722855@nixpkgs.nixlore.dev>
In-Reply-To: <11330@nixpkgs.nixlore.dev>
References: <11330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11330#issuecomment-492722855
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also seem to run into this issue even with `libffi` installed.
```
Collecting ansible>=2.7.8 (from -r requirements.txt (line 1))
  Using cached https://files.pythonhosted.org/packages/9a/9d/5e3d67bd998236f32a72f255394eccd1e22b3e2843aa60dc30dd164816d0/ansible-2.7.10.tar.gz
Collecting jinja2>=2.9.6 (from -r requirements.txt (line 2))
  Using cached https://files.pythonhosted.org/packages/1d/e7/fd8b501e7a6dfe492a433deb7b9d833d39ca74916fa8bc63dd1a4947a671/Jinja2-2.10.1-py2.py3-none-any.whl
Collecting netaddr (from -r requirements.txt (line 3))
  Using cached https://files.pythonhosted.org/packages/ba/97/ce14451a9fd7bdb5a397abf99b24a1a6bb7a1a440b019bebd2e9a0dbec74/netaddr-0.7.19-py2.py3-none-any.whl
Collecting pbr>=1.6 (from -r requirements.txt (line 4))
  Using cached https://files.pythonhosted.org/packages/07/3e/22d1d35a4b51706ca3590c54359aeb5fa7ea60df46180143a3ea13d45f29/pbr-5.2.0-py2.py3-none-any.whl
Collecting hvac (from -r requirements.txt (line 5))
  Using cached https://files.pythonhosted.org/packages/97/96/ee2d10b985bb756cbcc8f177bb4eb5cb780a749fb15cff443f9a33751de5/hvac-0.8.2-py2.py3-none-any.whl
Collecting jmespath (from -r requirements.txt (line 6))
  Using cached https://files.pythonhosted.org/packages/83/94/7179c3832a6d45b266ddb2aac329e101367fbdb11f425f13771d27f225bb/jmespath-0.9.4-py2.py3-none-any.whl
Collecting ruamel.yaml (from -r requirements.txt (line 7))
  Using cached https://files.pythonhosted.org/packages/24/f1/1adcf396711d3c9c30b67a5c850cfb64afbccd41d7d85adf87732e4b156f/ruamel.yaml-0.15.94.tar.gz
Collecting clibffi (from -r requirements.txt (line 8))
  ERROR: Could not find a version that satisfies the requirement clibffi (from -r requirements.txt (line 8)) (from versions: none)
ERROR: No matching distribution found for clibffi (from -r requirements.txt (line 8))
(my-new-python-venv) 
[root@mark:~/kubespray]# vim re
(my-new-python-venv) 
[root@mark:~/kubespray]# vim re
recover-control-plane.yml  remove-node.yml            requirements.txt           reset.yml                  
(my-new-python-venv) 
[root@mark:~/kubespray]# vim re
recover-control-plane.yml  remove-node.yml            requirements.txt           reset.yml                  
(my-new-python-venv) 
[root@mark:~/kubespray]# vim requirements.txt 
(my-new-python-venv) 
[root@mark:~/kubespray]# vim re
(my-new-python-venv) 
[root@mark:~/kubespray]# pip install -r requirements.txt
Collecting ansible>=2.7.8 (from -r requirements.txt (line 1))
  Using cached https://files.pythonhosted.org/packages/9a/9d/5e3d67bd998236f32a72f255394eccd1e22b3e2843aa60dc30dd164816d0/ansible-2.7.10.tar.gz
Collecting jinja2>=2.9.6 (from -r requirements.txt (line 2))
  Using cached https://files.pythonhosted.org/packages/1d/e7/fd8b501e7a6dfe492a433deb7b9d833d39ca74916fa8bc63dd1a4947a671/Jinja2-2.10.1-py2.py3-none-any.whl
Collecting netaddr (from -r requirements.txt (line 3))
  Using cached https://files.pythonhosted.org/packages/ba/97/ce14451a9fd7bdb5a397abf99b24a1a6bb7a1a440b019bebd2e9a0dbec74/netaddr-0.7.19-py2.py3-none-any.whl
Collecting pbr>=1.6 (from -r requirements.txt (line 4))
  Using cached https://files.pythonhosted.org/packages/07/3e/22d1d35a4b51706ca3590c54359aeb5fa7ea60df46180143a3ea13d45f29/pbr-5.2.0-py2.py3-none-any.whl
Collecting hvac (from -r requirements.txt (line 5))
  Using cached https://files.pythonhosted.org/packages/97/96/ee2d10b985bb756cbcc8f177bb4eb5cb780a749fb15cff443f9a33751de5/hvac-0.8.2-py2.py3-none-any.whl
Collecting jmespath (from -r requirements.txt (line 6))
  Using cached https://files.pythonhosted.org/packages/83/94/7179c3832a6d45b266ddb2aac329e101367fbdb11f425f13771d27f225bb/jmespath-0.9.4-py2.py3-none-any.whl
Collecting ruamel.yaml (from -r requirements.txt (line 7))
  Using cached https://files.pythonhosted.org/packages/24/f1/1adcf396711d3c9c30b67a5c850cfb64afbccd41d7d85adf87732e4b156f/ruamel.yaml-0.15.94.tar.gz
Collecting PyYAML (from ansible>=2.7.8->-r requirements.txt (line 1))
  Using cached https://files.pythonhosted.org/packages/9f/2c/9417b5c774792634834e730932745bc09a7d36754ca00acf1ccd1ac2594d/PyYAML-5.1.tar.gz
Collecting paramiko (from ansible>=2.7.8->-r requirements.txt (line 1))
  Using cached https://files.pythonhosted.org/packages/cf/ae/94e70d49044ccc234bfdba20114fa947d7ba6eb68a2e452d89b920e62227/paramiko-2.4.2-py2.py3-none-any.whl
Collecting cryptography (from ansible>=2.7.8->-r requirements.txt (line 1))
  Using cached https://files.pythonhosted.org/packages/07/ca/bc827c5e55918ad223d59d299fff92f3563476c3b00d0a9157d9c0217449/cryptography-2.6.1.tar.gz
  Installing build dependencies ... error
  ERROR: Complete output from command /root/my-new-python-venv/bin/python3.6 /root/my-new-python-venv/lib/python3.6/site-packages/pip install --ignore-installed --no-user --prefix /tmp/pip-build-env-u97v55pm/overlay --no-warn-script-location --no-binary :none: --only-binary :none: -i https://pypi.org/simple -- 'setuptools>=18.5' wheel 'cffi>=1.8,!=1.11.3; python_implementation != '"'"'PyPy'"'"'':
  ERROR: Collecting setuptools>=18.5
    Using cached https://files.pythonhosted.org/packages/ec/51/f45cea425fd5cb0b0380f5b0f048ebc1da5b417e48d304838c02d6288a1e/setuptools-41.0.1-py2.py3-none-any.whl
  Collecting wheel
    Using cached https://files.pythonhosted.org/packages/bb/10/44230dd6bf3563b8f227dbf344c908d412ad2ff48066476672f3a72e174e/wheel-0.33.4-py2.py3-none-any.whl
  Collecting cffi!=1.11.3,>=1.8
    Using cached https://files.pythonhosted.org/packages/93/1a/ab8c62b5838722f29f3daffcc8d4bd61844aa9b5f437341cc890ceee483b/cffi-1.12.3.tar.gz
  Collecting pycparser (from cffi!=1.11.3,>=1.8)
  Building wheels for collected packages: cffi
    Building wheel for cffi (setup.py): started
    Building wheel for cffi (setup.py): finished with status 'error'
    ERROR: Complete output from command /root/my-new-python-venv/bin/python3.6 -u -c 'import setuptools, tokenize;__file__='"'"'/tmp/pip-install-ac1zvbfq/cffi/setup.py'"'"';f=getattr(tokenize, '"'"'open'"'"', open)(__file__);code=f.read().replace('"'"'\r\n'"'"', '"'"'\n'"'"');f.close();exec(compile(code, __file__, '"'"'exec'"'"'))' bdist_wheel -d /tmp/pip-wheel-a52716o2 --python-tag cp36:
    ERROR: running bdist_wheel
    running build
    running build_py
    creating build
    creating build/lib.linux-x86_64-3.6
    creating build/lib.linux-x86_64-3.6/cffi
    copying cffi/recompiler.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/verifier.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/cffi_opcode.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/setuptools_ext.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/__init__.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/lock.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/api.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/vengine_gen.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/pkgconfig.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/ffiplatform.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/cparser.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/backend_ctypes.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/error.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/commontypes.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/model.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/vengine_cpy.py -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/_cffi_include.h -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/parse_c_type.h -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/_embedding.h -> build/lib.linux-x86_64-3.6/cffi
    copying cffi/_cffi_errors.h -> build/lib.linux-x86_64-3.6/cffi
    running build_ext
    building '_cffi_backend' extension
    creating build/temp.linux-x86_64-3.6
    creating build/temp.linux-x86_64-3.6/c
    gcc -pthread -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DUSE__THREAD -DHAVE_SYNC_SYNCHRONIZE -I/usr/include/ffi -I/usr/include/libffi -I/nix/store/lwwk80ls3sb1dfljfsrrx6wlkjkd8imn-python3-3.6.8/include/python3.6m -c c/_cffi_backend.c -o build/temp.linux-x86_64-3.6/c/_cffi_backend.o
    c/_cffi_backend.c:15:10: fatal error: ffi.h: No such file or directory
     #include <ffi.h>
              ^~~~~~~
    compilation terminated.
    error: command 'gcc' failed with exit status 1
    ----------------------------------------
    ERROR: Failed building wheel for cffi
    Running setup.py clean for cffi
  Failed to build cffi
  Installing collected packages: setuptools, wheel, pycparser, cffi
    Running setup.py install for cffi: started
      Running setup.py install for cffi: finished with status 'error'
      ERROR: Complete output from command /root/my-new-python-venv/bin/python3.6 -u -c 'import setuptools, tokenize;__file__='"'"'/tmp/pip-install-ac1zvbfq/cffi/setup.py'"'"';f=getattr(tokenize, '"'"'open'"'"', open)(__file__);code=f.read().replace('"'"'\r\n'"'"', '"'"'\n'"'"');f.close();exec(compile(code, __file__, '"'"'exec'"'"'))' install --record /tmp/pip-record-nay4qaj9/install-record.txt --single-version-externally-managed --prefix /tmp/pip-build-env-u97v55pm/overlay --compile --install-headers /root/my-new-python-venv/include/site/python3.6/cffi:
      ERROR: running install
      running build
      running build_py
      creating build
      creating build/lib.linux-x86_64-3.6
      creating build/lib.linux-x86_64-3.6/cffi
      copying cffi/recompiler.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/verifier.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/cffi_opcode.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/setuptools_ext.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/__init__.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/lock.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/api.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/vengine_gen.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/pkgconfig.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/ffiplatform.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/cparser.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/backend_ctypes.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/error.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/commontypes.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/model.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/vengine_cpy.py -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/_cffi_include.h -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/parse_c_type.h -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/_embedding.h -> build/lib.linux-x86_64-3.6/cffi
      copying cffi/_cffi_errors.h -> build/lib.linux-x86_64-3.6/cffi
      running build_ext
      building '_cffi_backend' extension
      creating build/temp.linux-x86_64-3.6
      creating build/temp.linux-x86_64-3.6/c
      gcc -pthread -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DUSE__THREAD -DHAVE_SYNC_SYNCHRONIZE -I/usr/include/ffi -I/usr/include/libffi -I/nix/store/lwwk80ls3sb1dfljfsrrx6wlkjkd8imn-python3-3.6.8/include/python3.6m -c c/_cffi_backend.c -o build/temp.linux-x86_64-3.6/c/_cffi_backend.o
      c/_cffi_backend.c:15:10: fatal error: ffi.h: No such file or directory
       #include <ffi.h>
                ^~~~~~~
      compilation terminated.
      error: command 'gcc' failed with exit status 1
      ----------------------------------------
  ERROR: Command "/root/my-new-python-venv/bin/python3.6 -u -c 'import setuptools, tokenize;__file__='"'"'/tmp/pip-install-ac1zvbfq/cffi/setup.py'"'"';f=getattr(tokenize, '"'"'open'"'"', open)(__file__);code=f.read().replace('"'"'\r\n'"'"', '"'"'\n'"'"');f.close();exec(compile(code, __file__, '"'"'exec'"'"'))' install --record /tmp/pip-record-nay4qaj9/install-record.txt --single-version-externally-managed --prefix /tmp/pip-build-env-u97v55pm/overlay --compile --install-headers /root/my-new-python-venv/include/site/python3.6/cffi" failed with error code 1 in /tmp/pip-install-ac1zvbfq/cffi/
  ----------------------------------------
ERROR: Command "/root/my-new-python-venv/bin/python3.6 /root/my-new-python-venv/lib/python3.6/site-packages/pip install --ignore-installed --no-user --prefix /tmp/pip-build-env-u97v55pm/overlay --no-warn-script-location --no-binary :none: --only-binary :none: -i https://pypi.org/simple -- 'setuptools>=18.5' wheel 'cffi>=1.8,!=1.11.3; python_implementation != '"'"'PyPy'"'"''" failed with error code 1 in None
```
If anyone has any suggestions.
