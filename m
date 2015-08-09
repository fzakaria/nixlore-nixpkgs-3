From: "tril0byte" <tril0byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: setting LD_LIBRARY_PATH breaks meld, ansible, possibly any Python app in Nixpkgs that use lib-dynload
Date: Sun, 09 Aug 2015 20:06:06 +0000
Message-ID: <9186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9186
X-GitHub-Login: tril0byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

export LD_LIBRARY_PATH=/usr/lib
/usr/lib contains libpython2.7.so

meld (with no arguments) fails with:
Traceback (most recent call last):
  File "/nix/store/9nmwbn4qlkr19mxv6qkdqcmkjblb86xv-meld-3.12.3/bin/..meld-wrapped-wrapped", line 22, in <module>
    import locale
  File "/nix/store/5aq9sjd0g4frmpqni0a6zykzkcnzc3al-python-2.7.9/lib/python2.7/locale.py", line 18, in <module>
    import operator
ImportError: /nix/store/5aq9sjd0g4frmpqni0a6zykzkcnzc3al-python-2.7.9/lib/python2.7/lib-dynload/operator.so: undefined symbol: _PyUnicodeUCS2_AsDefaultEncodedString

ansible (when called with any arguments or no arguments) fails with:
Traceback (most recent call last):
  File "/nix/store/y9c69z1iyfnxxfzv0h4v64cx6lvfad45-ansible-1.9.1/bin/.ansible-wrapped", line 37, in <module>
    from ansible.runner import Runner
  File "/nix/store/y9c69z1iyfnxxfzv0h4v64cx6lvfad45-ansible-1.9.1/lib/python2.7/site-packages/ansible/runner/**init**.py", line 25, in <module>
    import tempfile
  File "/nix/store/ss1aq46xwhnqikq5bjs02sb9xrim2bb3-python-2.7.10/lib/python2.7/tempfile.py", line 32, in <module>
    import io as _io
  File "/nix/store/ss1aq46xwhnqikq5bjs02sb9xrim2bb3-python-2.7.10/lib/python2.7/io.py", line 51, in <module>
    import _io
ImportError: /nix/store/ss1aq46xwhnqikq5bjs02sb9xrim2bb3-python-2.7.10/lib/python2.7/lib-dynload/_io.so: undefined symbol: _PyErr_ReplaceException

I believe the compiled python .so files are being linked with the system libpython2.7.so in this case.
I expect environment variables set in my shell not to interfere with the operation of these packages.
I expect it is a bug that they break when the variable is set.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9186
