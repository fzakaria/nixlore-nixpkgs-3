From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: duplicity-0.8.10 fails its test suite
Date: Sat, 14 Mar 2020 22:12:47 +0000
Message-ID: <82618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82618
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current versions of `master` can no longer build `duplicity` because of the following test suite failures:

~~~
___________________________ Par2BackendTest.test_get ___________________________

self = <testing.unit.test_backend_instance.Par2BackendTest testMethod=test_get>

    def test_get(self):
        if self.backend is None:
            return
        self.backend._put(self.local, b'a')
        getfile = path.Path(u'testfiles/getfile')
>       self.backend._get(b'a', getfile)

unit/test_backend_instance.py:61:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
../duplicity/backends/par2backend.py:125: in get
    self.wrapped_backend._get(par2file.get_filename(), par2file)
../duplicity/backends/localbackend.py:62: in _get
    local_path.writefileobj(source_path.open(u"rb"))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = ((b'a.par2',) b'testfiles/output/a.par2' None), mode = 'rb'

    def open(self, mode=u"rb"):
        u"""
        Return fileobj associated with self

        Usually this is just the file data on disk, but can be
        replaced with arbitrary data using the setfileobj method.
        """
        assert not self.opened
        if self.fileobj:
            result = self.fileobj
        else:
>           result = open(self.name, mode)
E           FileNotFoundError: [Errno 2] No such file or directory: b'testfiles/output/a.par2'

../duplicity/path.py:591: FileNotFoundError
__________________________ Par2BackendTest.test_move ___________________________

self = <testing.unit.test_backend_instance.Par2BackendTest testMethod=test_move>

    def test_move(self):
        if self.backend is None:
            return
        if not hasattr(self.backend, u'_move'):
            return

        copy = path.Path(u'testfiles/copy')
        self.local.copy(copy)

        self.backend._move(self.local, b'a')
        self.assertTrue(b'a' in self.backend._list())
        self.assertFalse(self.local.exists())

        getfile = path.Path(u'testfiles/getfile')
>       self.backend._get(b'a', getfile)

unit/test_backend_instance.py:141:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
../duplicity/backends/par2backend.py:125: in get
    self.wrapped_backend._get(par2file.get_filename(), par2file)
../duplicity/backends/localbackend.py:62: in _get
    local_path.writefileobj(source_path.open(u"rb"))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = ((b'a.par2',) b'testfiles/output/a.par2' None), mode = 'rb'

    def open(self, mode=u"rb"):
        u"""
        Return fileobj associated with self

        Usually this is just the file data on disk, but can be
        replaced with arbitrary data using the setfileobj method.
        """
        assert not self.opened
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = ((b'a.par2',) b'testfiles/output/a.par2' None), mode = 'rb'

    def open(self, mode=u"rb"):
        u"""
        Return fileobj associated with self

        Usually this is just the file data on disk, but can be
        replaced with arbitrary data using the setfileobj method.
        """
        assert not self.opened
        if self.fileobj:
            result = self.fileobj
        else:
>           result = open(self.name, mode)
E           FileNotFoundError: [Errno 2] No such file or directory: b'testfiles/output/a.par2'

../duplicity/path.py:591: FileNotFoundError
__________________________ Par2BackendTest.test_move ___________________________

self = <testing.unit.test_backend_instance.Par2BackendTest testMethod=test_move>

    def test_move(self):
        if self.backend is None:
            return
        if not hasattr(self.backend, u'_move'):
            return

        copy = path.Path(u'testfiles/copy')
        self.local.copy(copy)

        self.backend._move(self.local, b'a')
        self.assertTrue(b'a' in self.backend._list())
        self.assertFalse(self.local.exists())

        getfile = path.Path(u'testfiles/getfile')
>       self.backend._get(b'a', getfile)

unit/test_backend_instance.py:141:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
../duplicity/backends/par2backend.py:125: in get
    self.wrapped_backend._get(par2file.get_filename(), par2file)
../duplicity/backends/localbackend.py:62: in _get
    local_path.writefileobj(source_path.open(u"rb"))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = ((b'a.par2',) b'testfiles/output/a.par2' None), mode = 'rb'

    def open(self, mode=u"rb"):
        u"""
        Return fileobj associated with self

        Usually this is just the file data on disk, but can be
        replaced with arbitrary data using the setfileobj method.
        """
        assert not self.opened
        if self.fileobj:
            result = self.fileobj
        else:
>           result = open(self.name, mode)
E           FileNotFoundError: [Errno 2] No such file or directory: b'testfiles/output/a.par2'

../duplicity/path.py:591: FileNotFoundError
============ 2 failed, 427 passed, 11 skipped in 586.37s (0:09:46) =============
~~~

It feels like b5126937b4031cfb30733559935c3e2f4afcb5e5 might be the cause.

Ping @FRidh.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82618
