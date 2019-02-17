From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pycurl tests fail on one machine but work on another
Date: Sun, 17 Feb 2019 13:20:09 +0000
Message-ID: <55945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55945
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Recently doing
```console
# nixos-rebuild boot --upgrade
```
on a MacBook with NixOS 18.09, i've got an error:
```
[...]
===End Flaky Test Report===
=============================== warnings summary ===============================
tests/setopt_lifecycle_test.py::TestString
  cannot collect test class 'TestString' because it has a __new__ constructor

-- Docs: https://docs.pytest.org/en/latest/warnings.html
= 5 failed, 371 passed, 9 skipped, 11 deselected, 1 warnings in 57.69 seconds ==
----------------------------------------
Exception happened during processing of request from ('127.0.0.1', 53666)
Traceback (most recent call last):
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/wsgiref/handlers.py", line 138, in run
    self.finish_response()
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/wsgiref/handlers.py", line 180, in finish_response
    self.write(data)
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/wsgiref/handlers.py", line 274, in write
    self.send_headers()
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/wsgiref/handlers.py", line 332, in send_headers
    self.send_preamble()
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/wsgiref/handlers.py", line 255, in send_preamble
    ('Date: %s\r\n' % format_date_time(time.time())).encode('iso-8859-1')
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/wsgiref/handlers.py", line 453, in _write
    result = self.stdout.write(data)
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/socketserver.py", line 803, in write
    self._sock.sendall(b)
BrokenPipeError: [Errno 32] Broken pipe

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/wsgiref/handlers.py", line 141, in run
    self.handle_error()
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/wsgiref/handlers.py", line 368, in handle_error
    self.finish_response()
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/wsgiref/handlers.py", line 180, in finish_response
    self.write(data)
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/wsgiref/handlers.py", line 274, in write
    self.send_headers()
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/wsgiref/handlers.py", line 331, in send_headers
    if not self.origin_server or self.client_is_modern():
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/wsgiref/handlers.py", line 344, in client_is_modern
    return self.environ['SERVER_PROTOCOL'].upper() != 'HTTP/0.9'
TypeError: 'NoneType' object is not subscriptable

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/socketserver.py", line 320, in _handle_request_noblock
    self.process_request(request, client_address)
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/socketserver.py", line 351, in process_request
    self.finish_request(request, client_address)
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/socketserver.py", line 364, in finish_request
    self.RequestHandlerClass(request, client_address, self)
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/socketserver.py", line 724, in __init__
    self.handle()
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/wsgiref/simple_server.py", line 133, in handle
    handler.run(self.server.get_app())
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/wsgiref/handlers.py", line 144, in run
    self.close()
  File "/nix/store/99p0nyqgayic2ipqx2x4lr4njl8f5nrz-python3-3.6.8/lib/python3.6/wsgiref/simple_server.py", line 35, in close
    self.status.split(' ',1)[0], self.bytes_sent
AttributeError: 'NoneType' object has no attribute 'split'
----------------------------------------
part1part2
builder for '/nix/store/wqsyjmqjknv201ng3arfs13v9nq2s1yg-python3.6-pycurl-7.43.0.2.drv' failed with exit code 1
building '/nix/store/xij66sxn2qm9bs93fch2j6797022z7v7-reload-container.drv'...
cannot build derivation '/nix/store/vxh240ix3s0q69fzjjhs6bfnjixnansp-system-config-printer-1.5.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/znbj382as1gx9g9gkyf9khy8kv7p5k9s-dbus-1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7kakv1xiwkkyml19q9h9zs1ravq719an-etc.drv': 1 dependencies couldn't be built
building '/nix/store/wjva8468ml1i6pvldnrymjsbwq3fl36f-stage-1-init.sh.drv'...
building '/nix/store/5nqjkqyvv6407xsrcjly4lrkw6cfijr9-xkb-validated.drv'...
cannot build derivation '/nix/store/780mzphw81j1mz5rc4cyvh8x50ar2llp-nixos-system-Alexey-MacBook-NixOS-18.09.2203.9bd45dddf81.drv': 1 dependencies couldn't be built
error: build of '/nix/store/780mzphw81j1mz5rc4cyvh8x50ar2llp-nixos-system-Alexey-MacBook-NixOS-18.09.2203.9bd45dddf81.drv' failed
```

[Here](https://gist.github.com/alexeymuranov/00672b04755120841f6481643ad01bbc) is the complete output of `nixos-rebuild` reproduced later.

However, I had no issues on another machine (an Asus) with a similar configuration. I copied over `configuration.nix` from MacBook, and `nixos-rebuild` still worked fine.

How can it be?

### Steps to reproduce

On the failing machine i can reproduce this with:
```console
# nixos-rebuild boot -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/9bd45dddf81.tar.gz
```

## Technical details

Here `nixos-rebuild` fails:
```console
alexey@Alexey-MacBook-NixOS:~$ nix-shell -p nix-info --run "nix-info -m"
/nix/store/a6rf8a474z5y01w4ld2v54d24kyqcxag-stdenv-linux/setup: line 784: /run/user/1000/env-vars: Permission denied
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.19, NixOS, 18.09.2098.d4a1e8975a6 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2203.9bd45dddf81"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Here it works:
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.23, NixOS, 18.09.2203.9bd45dddf81 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(alexey): `"nixos-17.03-17.03.1949.78e9665b48f, nixos-17.09-17.09.3238.e984f9e48e1"`
 - channels(root): `"nixos-18.09.2203.9bd45dddf81"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55945
