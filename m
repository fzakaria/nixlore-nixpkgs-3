From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace Bazaar with Breezy
Date: Fri, 28 Feb 2020 09:33:08 +0000
Message-ID: <80740.c592429598@nixpkgs.nixlore.dev>
In-Reply-To: <80740@nixpkgs.nixlore.dev>
References: <80740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80740#issuecomment-592429598
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried replacing breezy into nix-prefetch-bzr and forcing a few fixed output derivations to rebuild. `fetch-bzr` seems to work in general and produces the same output as before, however nix-prefetch-bzr has some issue: this commands fails 

    nix-prefetch-bzr https://code.launchpad.net/~fourmond/pmount/main

```
Traceback (most recent call last):
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/commands.py", line 1016, in exception_to_return_code
    return the_callable(*args, **kwargs)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/commands.py", line 1202, in run_bzr
    ret = run(*run_argv)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/commands.py", line 759, in run_argv_aliases
    return self.run(**all_cmd_args)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/commands.py", line 784, in run
    return self._operation.run_simple(*args, **kwargs)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/cleanup.py", line 137, in run_simple
    self.cleanups, self.func, *args, **kwargs)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/cleanup.py", line 166, in _do_with_cleanups
    result = func(*args, **kwargs)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/builtins.py", line 3316, in run
    branch_or_subdir)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/controldir.py", line 814, in open_containing_tree_or_branch
    possible_transports=possible_transports)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/controldir.py", line 753, in open_containing
    return klass.open_containing_from_transport(transport)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/controldir.py", line 774, in open_containing_from_transport
    result = klass.open_from_transport(a_transport)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/controldir.py", line 737, in open_from_transport
    find_format, transport, redirected)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/transport/__init__.py", line 1613, in do_catching_redirections
    return action(transport)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/controldir.py", line 725, in find_format
    probers=probers)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/controldir.py", line 1162, in find_format
    return prober.probe_transport(transport)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/bzr/__init__.py", line 86, in probe_transport
    server_version = medium.protocol_version()
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/bzr/smart/medium.py", line 831, in protocol_version
    client_protocol.query_version()
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/bzr/smart/protocol.py", line 806, in query_version
    self.call(b'hello')
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/bzr/smart/protocol.py", line 644, in call
    self._request.finished_writing()
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/bzr/smart/medium.py", line 613, in finished_writing
    self._finished_writing()
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/transport/http/__init__.py", line 727, in _finished_writing
    data = self._medium.send_http_smart_request(self._buffer)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/transport/http/__init__.py", line 691, in send_http_smart_request
    code, body_filelike = t._post(bytes)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/transport/http/__init__.py", line 427, in _post
    accepted_errors=[200, 403]))
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/transport/http/__init__.py", line 116, in _perform
    response = self._opener.open(request)
  File "/nix/store/ja04f3cmapzb3f2mvjrb883bfqclsirq-python3-3.7.6/lib/python3.7/urllib/request.py", line 525, in open
    response = self._open(req, data)
  File "/nix/store/ja04f3cmapzb3f2mvjrb883bfqclsirq-python3-3.7.6/lib/python3.7/urllib/request.py", line 543, in _open
    '_open', req)
  File "/nix/store/ja04f3cmapzb3f2mvjrb883bfqclsirq-python3-3.7.6/lib/python3.7/urllib/request.py", line 503, in _call_chain
    result = func(*args)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/transport/http/_urllib2_wrappers.py", line 942, in https_open
    connect = _ConnectRequest(request)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/transport/http/_urllib2_wrappers.py", line 584, in __init__
    connection=request.connection)
  File "/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/lib/python3.7/site-packages/breezy/transport/http/_urllib2_wrappers.py", line 530, in __init__
    origin_req_host, unverifiable)
  File "/nix/store/ja04f3cmapzb3f2mvjrb883bfqclsirq-python3-3.7.6/lib/python3.7/urllib/request.py", line 328, in __init__
    self.full_url = url
  File "/nix/store/ja04f3cmapzb3f2mvjrb883bfqclsirq-python3-3.7.6/lib/python3.7/urllib/request.py", line 354, in full_url
    self._parse()
  File "/nix/store/ja04f3cmapzb3f2mvjrb883bfqclsirq-python3-3.7.6/lib/python3.7/urllib/request.py", line 384, in _parse
    self.host, self.selector = splithost(rest)
AttributeError: can't set attribute

brz 3.0.2 on python 3.7.6 (Linux-5.5.6-x86_64-with-glibc2.2.5)
arguments:
    ['/nix/store/h7i8sxlxjibfbqrp8cm431gg2ay34x0s-python3.7-breezy-3.0.2/bin/b
    rz', 'export', 'brz-export',
    'https://code.launchpad.net/~fourmond/pmount/main']
plugins: bash_completion[3.0.2], changelog_merge[3.0.2],
    commitfromnews[3.0.2], cvs[3.0.2], darcs[3.0.2], email[3.0.2],
    fastimport[3.0.2], launchpad[3.0.2], mtn[3.0.2],
    netrc_credential_store[3.0.2], news_merge[3.0.2], po_merge[3.0.2],
    propose[3.0.2], repodebug[3.0.2], stats[3.0.2], upload[3.0.2],
    weave_fmt[3.0.2]
encoding: 'utf-8', fsenc: 'utf-8', lang: 'en_GB.UTF-8'

*** Bazaar has encountered an internal error.  This probably indicates a
    bug in Bazaar.  You can help us fix it by filing a bug report at
        https://bugs.launchpad.net/brz/+filebug
    including this traceback and a description of the problem.
```
