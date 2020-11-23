From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.testing-postgresql: init at unstable-2017-10-31
Date: Mon, 23 Nov 2020 21:01:54 +0000
Message-ID: <74716.c732423867@nixpkgs.nixlore.dev>
In-Reply-To: <74716@nixpkgs.nixlore.dev>
References: <74716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74716#issuecomment-732423867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me:
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/slqzfj67fc121m106yypd4lqzh808rrv-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
running bdist_wheel
The [wheel] section is deprecated. Use [bdist_wheel] instead.
running build
running build_py
creating _build
creating _build/lib
creating _build/lib/testing
copying src/testing/postgresql.py -> _build/lib/testing
copying src/testing/__init__.py -> _build/lib/testing
running egg_info
creating src/testing.postgresql.egg-info
writing src/testing.postgresql.egg-info/PKG-INFO
writing dependency_links to src/testing.postgresql.egg-info/dependency_links.txt
writing namespace_packages to src/testing.postgresql.egg-info/namespace_packages.txt
writing requirements to src/testing.postgresql.egg-info/requires.txt
writing top-level names to src/testing.postgresql.egg-info/top_level.txt
writing manifest file 'src/testing.postgresql.egg-info/SOURCES.txt'
reading manifest file 'src/testing.postgresql.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'src/testing.postgresql.egg-info/SOURCES.txt'
installing to _build/bdist.linux-x86_64/wheel
running install
running install_lib
Skipping installation of _build/bdist.linux-x86_64/wheel/testing/__init__.py (namespace package)
copying testing/postgresql.py -> _build/bdist.linux-x86_64/wheel/testing
running install_egg_info
Copying src/testing.postgresql.egg-info to _build/bdist.linux-x86_64/wheel/testing.postgresql-1.3.0-py3.8.egg-info
Installing _build/bdist.linux-x86_64/wheel/testing.postgresql-1.3.0-py3.8-nspkg.pth
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating _build/bdist.linux-x86_64/wheel/testing.postgresql-1.3.0.dist-info/WHEEL
creating 'dist/testing.postgresql-1.3.0-py2.py3-none-any.whl' and adding '_build/bdist.linux-x86_64/wheel' to it
adding 'testing.postgresql-1.3.0-py3.8-nspkg.pth'
adding 'testing/postgresql.py'
adding 'testing.postgresql-1.3.0.dist-info/LICENSE'
adding 'testing.postgresql-1.3.0.dist-info/METADATA'
adding 'testing.postgresql-1.3.0.dist-info/WHEEL'
adding 'testing.postgresql-1.3.0.dist-info/namespace_packages.txt'
adding 'testing.postgresql-1.3.0.dist-info/top_level.txt'
adding 'testing.postgresql-1.3.0.dist-info/RECORD'
removing _build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/source/dist /build/source
[33mDEPRECATION: The -b/--build/--build-dir/--build-directory option is deprecated. pip 20.3 will remove support for this functionality. A possible replacement is use the TMPDIR/TEMP/TMP environment variable, possibly combined with --no-clean. You can find discussion regarding this at https://github.com/pypa/pip/issues/8333.[0m
Processing ./testing.postgresql-1.3.0-py2.py3-none-any.whl
Requirement already satisfied: pg8000>=1.10 in /nix/store/3qp0fbihgavcdbp7xj0mlza1p59gsql2-python3.8-pg8000-1.16.6/lib/python3.8/site-packages (from testing.postgresql==1.3.0) (1.16.6)
Requirement already satisfied: testing.common.database>=1.1.0 in /nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages (from testing.postgresql==1.3.0) (2.0.3)
Requirement already satisfied: scramp==1.2.0 in /nix/store/gd7v3zwgsjw0rbxib5kdpvccwvffdm6a-python3.8-scramp-1.2.0/lib/python3.8/site-packages (from pg8000>=1.10->testing.postgresql==1.3.0) (1.2.0)
Installing collected packages: testing.postgresql
Successfully installed testing.postgresql-1.3.0
/build/source
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bx4l4nf6n1k0ki1akdg721smzpaal0h2-python3.8-testing.postgresql-unstable-2017-10-31
strip is /nix/store/p3kn26g5nhmx6spn37ar3mn0xjbzks3g-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bx4l4nf6n1k0ki1akdg721smzpaal0h2-python3.8-testing.postgresql-unstable-2017-10-31/lib 
patching script interpreter paths in /nix/store/bx4l4nf6n1k0ki1akdg721smzpaal0h2-python3.8-testing.postgresql-unstable-2017-10-31
checking for references to /build/ in /nix/store/bx4l4nf6n1k0ki1akdg721smzpaal0h2-python3.8-testing.postgresql-unstable-2017-10-31...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.8.6, pytest-5.4.3, py-1.9.0, pluggy-0.13.1
rootdir: /build/source
[1mcollecting ... [0m[1m
collected 17 items                                                             [0m

tests/test_postgresql.py [31mF[0m[31mF[0m[31mF[0m[31mF[0m[32m.[0m[31mF[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[31mF[0m[31mF[0m[31m                               [100%][0m

=================================== FAILURES ===================================
[31m[1m____________________ TestPostgresql.test_PostgresqlFactory _____________________[0m

self = <test_postgresql.TestPostgresql testMethod=test_PostgresqlFactory>

    def test_PostgresqlFactory(self):
>       Postgresql = testing.postgresql.PostgresqlFactory(cache_initialized_db=True)

[1m[31mtests/test_postgresql.py[0m:237: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:53: in __init__
    self.cache.setup()
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:125: in setup
    self.initialize_database()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <testing.postgresql.Postgresql object at 0x7ffff5e797c0>

    def initialize_database(self):
        if not os.path.exists(os.path.join(self.base_dir, 'data', 'PG_VERSION')):
            args = ([self.initdb, '-D', os.path.join(self.base_dir, 'data'), '--lc-messages=C'] +
                    self.settings['initdb_args'].split())
    
            try:
                p = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
                output, err = p.communicate()
                if p.returncode != 0:
>                   raise RuntimeError("initdb failed: %r" % err)
[1m[31mE                   RuntimeError: initdb failed: b'popen failure: Cannot allocate memory\nThe program "postgres" is needed by initdb but was not found in the\nsame directory as "/nix/store/vb8fjkkncl03h837k3mcfil3pw3fyrp7-postgresql-11.9/bin/initdb".\nCheck your installation.\n'[0m

[1m[31m/nix/store/bx4l4nf6n1k0ki1akdg721smzpaal0h2-python3.8-testing.postgresql-unstable-2017-10-31/lib/python3.8/site-packages/testing/postgresql.py[0m:87: RuntimeError
[31m[1m________ TestPostgresql.test_PostgresqlFactory_with_initialized_handler ________[0m

self = <test_postgresql.TestPostgresql testMethod=test_PostgresqlFactory_with_initialized_handler>

    def test_PostgresqlFactory_with_initialized_handler(self):
        def handler(pgsql):
            conn = pg8000.connect(**pgsql.dsn())
            with closing(conn.cursor()) as cursor:
                cursor.execute("CREATE TABLE hello(id int, value varchar(256))")
                cursor.execute("INSERT INTO hello values(1, 'hello'), (2, 'ciao')")
            conn.commit()
            conn.close()
    
>       Postgresql = testing.postgresql.PostgresqlFactory(cache_initialized_db=True,
                                                          on_initialized=handler)

[1m[31mtests/test_postgresql.py[0m:256: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:40: in __init__
    self.cache = self.target_class(**self.settings)
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:96: in __init__
    self.setup()
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:125: in setup
    self.initialize_database()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <testing.postgresql.Postgresql object at 0x7ffff5e30340>

    def initialize_database(self):
        if not os.path.exists(os.path.join(self.base_dir, 'data', 'PG_VERSION')):
            args = ([self.initdb, '-D', os.path.join(self.base_dir, 'data'), '--lc-messages=C'] +
                    self.settings['initdb_args'].split())
    
            try:
                p = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
                output, err = p.communicate()
                if p.returncode != 0:
>                   raise RuntimeError("initdb failed: %r" % err)
[1m[31mE                   RuntimeError: initdb failed: b'popen failure: Cannot allocate memory\nThe program "postgres" is needed by initdb but was not found in the\nsame directory as "/nix/store/vb8fjkkncl03h837k3mcfil3pw3fyrp7-postgresql-11.9/bin/initdb".\nCheck your installation.\n'[0m

[1m[31m/nix/store/bx4l4nf6n1k0ki1akdg721smzpaal0h2-python3.8-testing.postgresql-unstable-2017-10-31/lib/python3.8/site-packages/testing/postgresql.py[0m:87: RuntimeError
[31m[1m__________________________ TestPostgresql.test_basic ___________________________[0m

self = <test_postgresql.TestPostgresql testMethod=test_basic>

    def test_basic(self):
        try:
            # start postgresql server
>           pgsql = testing.postgresql.Postgresql()

[1m[31mtests/test_postgresql.py[0m:20: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <testing.postgresql.Postgresql object at 0x7ffff6ac8850>, kwargs = {}

    def __init__(self, **kwargs):
        self.name = self.__class__.__name__
        self.settings = dict(self.DEFAULT_SETTINGS)
        self.settings.update(kwargs)
        self.child_process = None
        self._owner_pid = os.getpid()
        self._use_tmpdir = False
    
        if os.name == 'nt':
            self.terminate_signal = signal.CTRL_BREAK_EVENT
    
        self.base_dir = self.settings.pop('base_dir')
        if self.base_dir:
            if self.base_dir[0] != '/':
                self.base_dir = os.path.join(os.getcwd(), self.base_dir)
        else:
            self.base_dir = tempfile.mkdtemp()
            self._use_tmpdir = True
    
        try:
            self.initialize()
    
            if self.settings['auto_start']:
                if self.settings['auto_start'] >= 2:
>                   self.setup()

[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:96: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <testing.postgresql.Postgresql object at 0x7ffff6ac8850>

    def setup(self):
        # copy data files
        if self.settings['copy_data_from']:
            try:
                data_dir = self.get_data_directory()
                copytree(self.settings['copy_data_from'], data_dir)
                os.chmod(data_dir, 0o700)
            except Exception as exc:
                raise RuntimeError("could not copytree %s to %s: %r" %
                                   (self.settings['copy_data_from'], data_dir, exc))
    
        # create directory tree
        for subdir in self.subdirectories:
            path = os.path.join(self.base_dir, subdir)
            if not os.path.exists(path):
                os.makedirs(path)
                os.chmod(path, 0o700)
    
        try:
>           self.initialize_database()

[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:125: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <testing.postgresql.Postgresql object at 0x7ffff6ac8850>

    def initialize_database(self):
        if not os.path.exists(os.path.join(self.base_dir, 'data', 'PG_VERSION')):
            args = ([self.initdb, '-D', os.path.join(self.base_dir, 'data'), '--lc-messages=C'] +
                    self.settings['initdb_args'].split())
    
            try:
                p = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
                output, err = p.communicate()
                if p.returncode != 0:
>                   raise RuntimeError("initdb failed: %r" % err)
[1m[31mE                   RuntimeError: initdb failed: b'popen failure: Cannot allocate memory\nThe program "postgres" is needed by initdb but was not found in the\nsame directory as "/nix/store/vb8fjkkncl03h837k3mcfil3pw3fyrp7-postgresql-11.9/bin/initdb".\nCheck your installation.\n'[0m

[1m[31m/nix/store/bx4l4nf6n1k0ki1akdg721smzpaal0h2-python3.8-testing.postgresql-unstable-2017-10-31/lib/python3.8/site-packages/testing/postgresql.py[0m:87: RuntimeError

[33mDuring handling of the above exception, another exception occurred:[0m

self = <test_postgresql.TestPostgresql testMethod=test_basic>

    def test_basic(self):
        try:
            # start postgresql server
            pgsql = testing.postgresql.Postgresql()
            self.assertIsNotNone(pgsql)
            params = pgsql.dsn()
            self.assertEqual('test', params['database'])
            self.assertEqual('127.0.0.1', params['host'])
            self.assertEqual(pgsql.settings['port'], params['port'])
            self.assertEqual('postgres', params['user'])
    
            # connect to postgresql (w/ psycopg2)
            conn = psycopg2.connect(**pgsql.dsn())
            self.assertIsNotNone(conn)
            self.assertRegexpMatches(pgsql.read_bootlog(), 'is ready to accept connections')
            conn.close()
    
            # connect to postgresql (w/ sqlalchemy)
            engine = sqlalchemy.create_engine(pgsql.url())
            self.assertIsNotNone(engine)
    
            # connect to postgresql (w/ pg8000)
            conn = pg8000.connect(**pgsql.dsn())
            self.assertIsNotNone(conn)
            self.assertRegexpMatches(pgsql.read_bootlog(), 'is ready to accept connections')
            conn.close()
        finally:
            # shutting down
>           pid = pgsql.server_pid
[1m[31mE           UnboundLocalError: local variable 'pgsql' referenced before assignment[0m

[1m[31mtests/test_postgresql.py[0m:45: UnboundLocalError
[31m[1m______________________ TestPostgresql.test_copy_data_from ______________________[0m

self = <test_postgresql.TestPostgresql testMethod=test_copy_data_from>

    def test_copy_data_from(self):
        try:
            tmpdir = tempfile.mkdtemp()
    
            # create new database
>           with testing.postgresql.Postgresql(base_dir=tmpdir) as pgsql:

[1m[31mtests/test_postgresql.py[0m:143: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:96: in __init__
    self.setup()
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:125: in setup
    self.initialize_database()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <testing.postgresql.Postgresql object at 0x7ffff5ddfe80>

    def initialize_database(self):
        if not os.path.exists(os.path.join(self.base_dir, 'data', 'PG_VERSION')):
            args = ([self.initdb, '-D', os.path.join(self.base_dir, 'data'), '--lc-messages=C'] +
                    self.settings['initdb_args'].split())
    
            try:
                p = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
                output, err = p.communicate()
                if p.returncode != 0:
>                   raise RuntimeError("initdb failed: %r" % err)
[1m[31mE                   RuntimeError: initdb failed: b'popen failure: Cannot allocate memory\nThe program "postgres" is needed by initdb but was not found in the\nsame directory as "/nix/store/vb8fjkkncl03h837k3mcfil3pw3fyrp7-postgresql-11.9/bin/initdb".\nCheck your installation.\n'[0m

[1m[31m/nix/store/bx4l4nf6n1k0ki1akdg721smzpaal0h2-python3.8-testing.postgresql-unstable-2017-10-31/lib/python3.8/site-packages/testing/postgresql.py[0m:87: RuntimeError
[31m[1m___________________________ TestPostgresql.test_fork ___________________________[0m

self = <test_postgresql.TestPostgresql testMethod=test_fork>

    @unittest.skipIf(os.name == 'nt', 'Windows does not have fork()')
    def test_fork(self):
>       pgsql = testing.postgresql.Postgresql()

[1m[31mtests/test_postgresql.py[0m:116: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:96: in __init__
    self.setup()
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:125: in setup
    self.initialize_database()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <testing.postgresql.Postgresql object at 0x7ffff5de2b80>

    def initialize_database(self):
        if not os.path.exists(os.path.join(self.base_dir, 'data', 'PG_VERSION')):
            args = ([self.initdb, '-D', os.path.join(self.base_dir, 'data'), '--lc-messages=C'] +
                    self.settings['initdb_args'].split())
    
            try:
                p = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
                output, err = p.communicate()
                if p.returncode != 0:
>                   raise RuntimeError("initdb failed: %r" % err)
[1m[31mE                   RuntimeError: initdb failed: b'popen failure: Cannot allocate memory\nThe program "postgres" is needed by initdb but was not found in the\nsame directory as "/nix/store/vb8fjkkncl03h837k3mcfil3pw3fyrp7-postgresql-11.9/bin/initdb".\nCheck your installation.\n'[0m

[1m[31m/nix/store/bx4l4nf6n1k0ki1akdg721smzpaal0h2-python3.8-testing.postgresql-unstable-2017-10-31/lib/python3.8/site-packages/testing/postgresql.py[0m:87: RuntimeError
[31m[1m___________________ TestPostgresql.test_multiple_postgresql ____________________[0m

self = <test_postgresql.TestPostgresql testMethod=test_multiple_postgresql>

    def test_multiple_postgresql(self):
>       pgsql1 = testing.postgresql.Postgresql()

[1m[31mtests/test_postgresql.py[0m:94: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:96: in __init__
    self.setup()
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:125: in setup
    self.initialize_database()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <testing.postgresql.Postgresql object at 0x7ffff5e6b070>

    def initialize_database(self):
        if not os.path.exists(os.path.join(self.base_dir, 'data', 'PG_VERSION')):
            args = ([self.initdb, '-D', os.path.join(self.base_dir, 'data'), '--lc-messages=C'] +
                    self.settings['initdb_args'].split())
    
            try:
                p = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
                output, err = p.communicate()
                if p.returncode != 0:
>                   raise RuntimeError("initdb failed: %r" % err)
[1m[31mE                   RuntimeError: initdb failed: b'popen failure: Cannot allocate memory\nThe program "postgres" is needed by initdb but was not found in the\nsame directory as "/nix/store/vb8fjkkncl03h837k3mcfil3pw3fyrp7-postgresql-11.9/bin/initdb".\nCheck your installation.\n'[0m

[1m[31m/nix/store/bx4l4nf6n1k0ki1akdg721smzpaal0h2-python3.8-testing.postgresql-unstable-2017-10-31/lib/python3.8/site-packages/testing/postgresql.py[0m:87: RuntimeError
[31m[1m___________________________ TestPostgresql.test_stop ___________________________[0m

self = <test_postgresql.TestPostgresql testMethod=test_stop>

    def test_stop(self):
        # start postgresql server
>       pgsql = testing.postgresql.Postgresql()

[1m[31mtests/test_postgresql.py[0m:57: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:96: in __init__
    self.setup()
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:125: in setup
    self.initialize_database()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <testing.postgresql.Postgresql object at 0x7ffff628a220>

    def initialize_database(self):
        if not os.path.exists(os.path.join(self.base_dir, 'data', 'PG_VERSION')):
            args = ([self.initdb, '-D', os.path.join(self.base_dir, 'data'), '--lc-messages=C'] +
                    self.settings['initdb_args'].split())
    
            try:
                p = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
                output, err = p.communicate()
                if p.returncode != 0:
>                   raise RuntimeError("initdb failed: %r" % err)
[1m[31mE                   RuntimeError: initdb failed: b'popen failure: Cannot allocate memory\nThe program "postgres" is needed by initdb but was not found in the\nsame directory as "/nix/store/vb8fjkkncl03h837k3mcfil3pw3fyrp7-postgresql-11.9/bin/initdb".\nCheck your installation.\n'[0m

[1m[31m/nix/store/bx4l4nf6n1k0ki1akdg721smzpaal0h2-python3.8-testing.postgresql-unstable-2017-10-31/lib/python3.8/site-packages/testing/postgresql.py[0m:87: RuntimeError
[31m[1m__________________ TestPostgresql.test_stop_on_child_process ___________________[0m

self = <test_postgresql.TestPostgresql testMethod=test_stop_on_child_process>

    @unittest.skipIf(os.name == 'nt', 'Windows does not have fork()')
    def test_stop_on_child_process(self):
>       pgsql = testing.postgresql.Postgresql()

[1m[31mtests/test_postgresql.py[0m:128: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:96: in __init__
    self.setup()
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:125: in setup
    self.initialize_database()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <testing.postgresql.Postgresql object at 0x7ffff5e55460>

    def initialize_database(self):
        if not os.path.exists(os.path.join(self.base_dir, 'data', 'PG_VERSION')):
            args = ([self.initdb, '-D', os.path.join(self.base_dir, 'data'), '--lc-messages=C'] +
                    self.settings['initdb_args'].split())
    
            try:
                p = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
                output, err = p.communicate()
                if p.returncode != 0:
>                   raise RuntimeError("initdb failed: %r" % err)
[1m[31mE                   RuntimeError: initdb failed: b'popen failure: Cannot allocate memory\nThe program "postgres" is needed by initdb but was not found in the\nsame directory as "/nix/store/vb8fjkkncl03h837k3mcfil3pw3fyrp7-postgresql-11.9/bin/initdb".\nCheck your installation.\n'[0m

[1m[31m/nix/store/bx4l4nf6n1k0ki1akdg721smzpaal0h2-python3.8-testing.postgresql-unstable-2017-10-31/lib/python3.8/site-packages/testing/postgresql.py[0m:87: RuntimeError
[31m[1m______________________ TestPostgresql.test_with_statement ______________________[0m

self = <test_postgresql.TestPostgresql testMethod=test_with_statement>

    def test_with_statement(self):
>       with testing.postgresql.Postgresql() as pgsql:

[1m[31mtests/test_postgresql.py[0m:81: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:96: in __init__
    self.setup()
[1m[31m/nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py[0m:125: in setup
    self.initialize_database()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <testing.postgresql.Postgresql object at 0x7ffff5ddd850>

    def initialize_database(self):
        if not os.path.exists(os.path.join(self.base_dir, 'data', 'PG_VERSION')):
            args = ([self.initdb, '-D', os.path.join(self.base_dir, 'data'), '--lc-messages=C'] +
                    self.settings['initdb_args'].split())
    
            try:
                p = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
                output, err = p.communicate()
                if p.returncode != 0:
>                   raise RuntimeError("initdb failed: %r" % err)
[1m[31mE                   RuntimeError: initdb failed: b'popen failure: Cannot allocate memory\nThe program "postgres" is needed by initdb but was not found in the\nsame directory as "/nix/store/vb8fjkkncl03h837k3mcfil3pw3fyrp7-postgresql-11.9/bin/initdb".\nCheck your installation.\n'[0m

[1m[31m/nix/store/bx4l4nf6n1k0ki1akdg721smzpaal0h2-python3.8-testing.postgresql-unstable-2017-10-31/lib/python3.8/site-packages/testing/postgresql.py[0m:87: RuntimeError
[33m=============================== warnings summary ===============================[0m
tests/test_postgresql.py::TestPostgresql::test_skipIfNotFound_found
  /nix/store/lygpkvwlfmq09p8wyqfnxhn6nr8nx43j-python3.8-testing.common.database-2.0.3/lib/python3.8/site-packages/testing/common/database.py:288: DeprecationWarning: Using or importing the ABCs from 'collections' instead of from 'collections.abc' is deprecated since Python 3.3, and in 3.9 it will stop working
    if isinstance(arg, collections.Callable):  # execute as simple decorator

-- Docs: https://docs.pytest.org/en/latest/warnings.html
=========================== short test summary info ============================
FAILED tests/test_postgresql.py::TestPostgresql::test_PostgresqlFactory - Run...
FAILED tests/test_postgresql.py::TestPostgresql::test_PostgresqlFactory_with_initialized_handler
FAILED tests/test_postgresql.py::TestPostgresql::test_basic - UnboundLocalErr...
FAILED tests/test_postgresql.py::TestPostgresql::test_copy_data_from - Runtim...
FAILED tests/test_postgresql.py::TestPostgresql::test_fork - RuntimeError: in...
FAILED tests/test_postgresql.py::TestPostgresql::test_multiple_postgresql - R...
FAILED tests/test_postgresql.py::TestPostgresql::test_stop - RuntimeError: in...
FAILED tests/test_postgresql.py::TestPostgresql::test_stop_on_child_process
FAILED tests/test_postgresql.py::TestPostgresql::test_with_statement - Runtim...
[31m==================== [31m[1m9 failed[0m, [32m8 passed[0m, [33m1 warning[0m[31m in 0.68s[0m[31m ====================[0m
```
