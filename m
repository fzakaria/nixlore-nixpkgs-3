From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flexget: issues with cherrypy
Date: Fri, 22 Dec 2017 16:01:41 +0000
Message-ID: <32982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32982
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On Nixos Unstable Small `flexget` now has issues with `cherrypy`

### Steps to reproduce

Add flexget to your configuration nix.
```
building path(s) ‘/nix/store/pzacqfzfdhvc7ih1paqhjc0i4c6h88s1-python2.7-CherryPy-11.0.0’
unpacking sources
unpacking source archive /nix/store/g5f8w6gly53b6sp2cp56v6603v9d724s-CherryPy-11.0.0.tar.gz
source root is CherryPy-11.0.0
setting SOURCE_DATE_EPOCH to timestamp 1499543655 of file CherryPy-11.0.0/setup.cfg
patching sources
configuring
building
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/cherrypy
copying cherrypy/_cperror.py -> build/lib/cherrypy
copying cherrypy/_cpchecker.py -> build/lib/cherrypy
copying cherrypy/_cpserver.py -> build/lib/cherrypy
copying cherrypy/_cpcompat.py -> build/lib/cherrypy
copying cherrypy/_cpreqbody.py -> build/lib/cherrypy
copying cherrypy/_cptools.py -> build/lib/cherrypy
copying cherrypy/_cpnative_server.py -> build/lib/cherrypy
copying cherrypy/_cplogging.py -> build/lib/cherrypy
copying cherrypy/__main__.py -> build/lib/cherrypy
copying cherrypy/daemon.py -> build/lib/cherrypy
copying cherrypy/_cpwsgi_server.py -> build/lib/cherrypy
copying cherrypy/_cprequest.py -> build/lib/cherrypy
copying cherrypy/_helper.py -> build/lib/cherrypy
copying cherrypy/_cpmodpy.py -> build/lib/cherrypy
copying cherrypy/_cpdispatch.py -> build/lib/cherrypy
copying cherrypy/__init__.py -> build/lib/cherrypy
copying cherrypy/_cptree.py -> build/lib/cherrypy
copying cherrypy/_cpconfig.py -> build/lib/cherrypy
copying cherrypy/_cpwsgi.py -> build/lib/cherrypy
creating build/lib/cherrypy/lib
copying cherrypy/lib/encoding.py -> build/lib/cherrypy/lib
copying cherrypy/lib/xmlrpcutil.py -> build/lib/cherrypy/lib
copying cherrypy/lib/auth.py -> build/lib/cherrypy/lib
copying cherrypy/lib/caching.py -> build/lib/cherrypy/lib
copying cherrypy/lib/cpstats.py -> build/lib/cherrypy/lib
copying cherrypy/lib/reprconf.py -> build/lib/cherrypy/lib
copying cherrypy/lib/cptools.py -> build/lib/cherrypy/lib
copying cherrypy/lib/auth_basic.py -> build/lib/cherrypy/lib
copying cherrypy/lib/jsontools.py -> build/lib/cherrypy/lib
copying cherrypy/lib/lockfile.py -> build/lib/cherrypy/lib
copying cherrypy/lib/profiler.py -> build/lib/cherrypy/lib
copying cherrypy/lib/httpauth.py -> build/lib/cherrypy/lib
copying cherrypy/lib/covercp.py -> build/lib/cherrypy/lib
copying cherrypy/lib/static.py -> build/lib/cherrypy/lib
copying cherrypy/lib/sessions.py -> build/lib/cherrypy/lib
copying cherrypy/lib/httputil.py -> build/lib/cherrypy/lib
copying cherrypy/lib/locking.py -> build/lib/cherrypy/lib
copying cherrypy/lib/auth_digest.py -> build/lib/cherrypy/lib
copying cherrypy/lib/gctools.py -> build/lib/cherrypy/lib
copying cherrypy/lib/__init__.py -> build/lib/cherrypy/lib
creating build/lib/cherrypy/tutorial
copying cherrypy/tutorial/tut02_expose_methods.py -> build/lib/cherrypy/tutorial
copying cherrypy/tutorial/tut09_files.py -> build/lib/cherrypy/tutorial
copying cherrypy/tutorial/tut06_default_method.py -> build/lib/cherrypy/tutorial
copying cherrypy/tutorial/tut03_get_and_post.py -> build/lib/cherrypy/tutorial
copying cherrypy/tutorial/tut01_helloworld.py -> build/lib/cherrypy/tutorial
copying cherrypy/tutorial/tut05_derived_objects.py -> build/lib/cherrypy/tutorial
copying cherrypy/tutorial/tut08_generators_and_yield.py -> build/lib/cherrypy/tutorial
copying cherrypy/tutorial/tut04_complex_site.py -> build/lib/cherrypy/tutorial
copying cherrypy/tutorial/__init__.py -> build/lib/cherrypy/tutorial
copying cherrypy/tutorial/tut10_http_errors.py -> build/lib/cherrypy/tutorial
copying cherrypy/tutorial/tut07_sessions.py -> build/lib/cherrypy/tutorial
creating build/lib/cherrypy/test
copying cherrypy/test/test_routes.py -> build/lib/cherrypy/test
copying cherrypy/test/test_virtualhost.py -> build/lib/cherrypy/test
copying cherrypy/test/webtest.py -> build/lib/cherrypy/test
copying cherrypy/test/test_wsgiapps.py -> build/lib/cherrypy/test
copying cherrypy/test/test_wsgi_ns.py -> build/lib/cherrypy/test
copying cherrypy/test/test_request_obj.py -> build/lib/cherrypy/test
copying cherrypy/test/test_mime.py -> build/lib/cherrypy/test
copying cherrypy/test/test_tools.py -> build/lib/cherrypy/test
copying cherrypy/test/modfastcgi.py -> build/lib/cherrypy/test
copying cherrypy/test/test_config.py -> build/lib/cherrypy/test
copying cherrypy/test/modwsgi.py -> build/lib/cherrypy/test
copying cherrypy/test/test_session.py -> build/lib/cherrypy/test
copying cherrypy/test/sessiondemo.py -> build/lib/cherrypy/test
copying cherrypy/test/test_http.py -> build/lib/cherrypy/test
copying cherrypy/test/test_json.py -> build/lib/cherrypy/test
copying cherrypy/test/test_iterator.py -> build/lib/cherrypy/test
copying cherrypy/test/test_encoding.py -> build/lib/cherrypy/test
copying cherrypy/test/test_caching.py -> build/lib/cherrypy/test
copying cherrypy/test/test_static.py -> build/lib/cherrypy/test
copying cherrypy/test/test_wsgi_vhost.py -> build/lib/cherrypy/test
copying cherrypy/test/test_etags.py -> build/lib/cherrypy/test
copying cherrypy/test/test_dynamicobjectmapping.py -> build/lib/cherrypy/test
copying cherrypy/test/test_misc_tools.py -> build/lib/cherrypy/test
copying cherrypy/test/test_refleaks.py -> build/lib/cherrypy/test
copying cherrypy/test/test_xmlrpc.py -> build/lib/cherrypy/test
copying cherrypy/test/test_core.py -> build/lib/cherrypy/test
copying cherrypy/test/checkerdemo.py -> build/lib/cherrypy/test
copying cherrypy/test/test_proxy.py -> build/lib/cherrypy/test
copying cherrypy/test/test_sessionauthenticate.py -> build/lib/cherrypy/test
copying cherrypy/test/modpy.py -> build/lib/cherrypy/test
copying cherrypy/test/test_auth_basic.py -> build/lib/cherrypy/test
copying cherrypy/test/test_httpauth.py -> build/lib/cherrypy/test
copying cherrypy/test/test_httplib.py -> build/lib/cherrypy/test
copying cherrypy/test/_test_states_demo.py -> build/lib/cherrypy/test
copying cherrypy/test/test_config_server.py -> build/lib/cherrypy/test
copying cherrypy/test/test_params.py -> build/lib/cherrypy/test
copying cherrypy/test/test_objectmapping.py -> build/lib/cherrypy/test
copying cherrypy/test/test_wsgi_unix_socket.py -> build/lib/cherrypy/test
copying cherrypy/test/test_auth_digest.py -> build/lib/cherrypy/test
copying cherrypy/test/test_states.py -> build/lib/cherrypy/test
copying cherrypy/test/test_tutorials.py -> build/lib/cherrypy/test
copying cherrypy/test/test_conn.py -> build/lib/cherrypy/test
copying cherrypy/test/_test_decorators.py -> build/lib/cherrypy/test
copying cherrypy/test/modfcgid.py -> build/lib/cherrypy/test
copying cherrypy/test/benchmark.py -> build/lib/cherrypy/test
copying cherrypy/test/test_compat.py -> build/lib/cherrypy/test
copying cherrypy/test/logtest.py -> build/lib/cherrypy/test
copying cherrypy/test/test_logging.py -> build/lib/cherrypy/test
copying cherrypy/test/helper.py -> build/lib/cherrypy/test
copying cherrypy/test/__init__.py -> build/lib/cherrypy/test
copying cherrypy/test/test_bus.py -> build/lib/cherrypy/test
creating build/lib/cherrypy/process
copying cherrypy/process/wspbus.py -> build/lib/cherrypy/process
copying cherrypy/process/servers.py -> build/lib/cherrypy/process
copying cherrypy/process/__init__.py -> build/lib/cherrypy/process
copying cherrypy/process/win32.py -> build/lib/cherrypy/process
copying cherrypy/process/plugins.py -> build/lib/cherrypy/process
creating build/lib/cherrypy/scaffold
copying cherrypy/scaffold/__init__.py -> build/lib/cherrypy/scaffold
running egg_info
writing requirements to CherryPy.egg-info/requires.txt
writing CherryPy.egg-info/PKG-INFO
writing top-level names to CherryPy.egg-info/top_level.txt
writing dependency_links to CherryPy.egg-info/dependency_links.txt
writing entry points to CherryPy.egg-info/entry_points.txt
reading manifest file 'CherryPy.egg-info/SOURCES.txt'
writing manifest file 'CherryPy.egg-info/SOURCES.txt'
copying cherrypy/favicon.ico -> build/lib/cherrypy
copying cherrypy/tutorial/README.rst -> build/lib/cherrypy/tutorial
copying cherrypy/tutorial/custom_error.html -> build/lib/cherrypy/tutorial
copying cherrypy/tutorial/pdf_file.pdf -> build/lib/cherrypy/tutorial
copying cherrypy/tutorial/tutorial.conf -> build/lib/cherrypy/tutorial
copying cherrypy/test/fastcgi.conf -> build/lib/cherrypy/test
copying cherrypy/test/fcgi.conf -> build/lib/cherrypy/test
copying cherrypy/test/style.css -> build/lib/cherrypy/test
copying cherrypy/test/test.pem -> build/lib/cherrypy/test
creating build/lib/cherrypy/test/static
copying cherrypy/test/static/404.html -> build/lib/cherrypy/test/static
copying cherrypy/test/static/dirback.jpg -> build/lib/cherrypy/test/static
copying cherrypy/test/static/index.html -> build/lib/cherrypy/test/static
copying cherrypy/scaffold/apache-fcgi.conf -> build/lib/cherrypy/scaffold
copying cherrypy/scaffold/example.conf -> build/lib/cherrypy/scaffold
copying cherrypy/scaffold/site.conf -> build/lib/cherrypy/scaffold
creating build/lib/cherrypy/scaffold/static
copying cherrypy/scaffold/static/made_with_cherrypy_small.png -> build/lib/cherrypy/scaffold/static
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/_cpconfig.py -> build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/__init__.py -> build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/_helper.py -> build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/favicon.ico -> build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/_cpwsgi.py -> build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/_cpmodpy.py -> build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/_cptree.py -> build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/_cprequest.py -> build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/daemon.py -> build/bdist.linux-x86_64/wheel/cherrypy
creating build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_etags.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/modwsgi.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/webtest.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/modpy.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_json.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/checkerdemo.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_http.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_tutorials.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_proxy.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/style.css -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_xmlrpc.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_static.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_mime.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
creating build/bdist.linux-x86_64/wheel/cherrypy/test/static
copying build/lib/cherrypy/test/static/404.html -> build/bdist.linux-x86_64/wheel/cherrypy/test/static
copying build/lib/cherrypy/test/static/index.html -> build/bdist.linux-x86_64/wheel/cherrypy/test/static
copying build/lib/cherrypy/test/static/dirback.jpg -> build/bdist.linux-x86_64/wheel/cherrypy/test/static
copying build/lib/cherrypy/test/test_tools.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_session.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/modfastcgi.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/_test_states_demo.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/sessiondemo.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_core.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_wsgi_ns.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_caching.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_virtualhost.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_request_obj.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_wsgi_vhost.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_httpauth.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_misc_tools.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_routes.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_config.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test.pem -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_bus.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_wsgi_unix_socket.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_conn.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_logging.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/__init__.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_objectmapping.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_compat.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_refleaks.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_config_server.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/_test_decorators.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_auth_basic.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/modfcgid.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_auth_digest.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/logtest.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_states.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/fastcgi.conf -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_iterator.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_encoding.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_httplib.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_params.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_dynamicobjectmapping.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/fcgi.conf -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_wsgiapps.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/helper.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/test_sessionauthenticate.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/test/benchmark.py -> build/bdist.linux-x86_64/wheel/cherrypy/test
copying build/lib/cherrypy/_cplogging.py -> build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/__main__.py -> build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/_cptools.py -> build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/_cpreqbody.py -> build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/_cpserver.py -> build/bdist.linux-x86_64/wheel/cherrypy
creating build/bdist.linux-x86_64/wheel/cherrypy/process
copying build/lib/cherrypy/process/servers.py -> build/bdist.linux-x86_64/wheel/cherrypy/process
copying build/lib/cherrypy/process/win32.py -> build/bdist.linux-x86_64/wheel/cherrypy/process
copying build/lib/cherrypy/process/__init__.py -> build/bdist.linux-x86_64/wheel/cherrypy/process
copying build/lib/cherrypy/process/plugins.py -> build/bdist.linux-x86_64/wheel/cherrypy/process
copying build/lib/cherrypy/process/wspbus.py -> build/bdist.linux-x86_64/wheel/cherrypy/process
copying build/lib/cherrypy/_cpwsgi_server.py -> build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/_cpchecker.py -> build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/_cpdispatch.py -> build/bdist.linux-x86_64/wheel/cherrypy
creating build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/encoding.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/cptools.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/jsontools.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/xmlrpcutil.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/covercp.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/reprconf.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/locking.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/gctools.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/auth_basic.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/profiler.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/lockfile.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/httpauth.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/auth_digest.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/auth.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/sessions.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/caching.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/cpstats.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/httputil.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/__init__.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/lib/static.py -> build/bdist.linux-x86_64/wheel/cherrypy/lib
copying build/lib/cherrypy/_cperror.py -> build/bdist.linux-x86_64/wheel/cherrypy
copying build/lib/cherrypy/_cpcompat.py -> build/bdist.linux-x86_64/wheel/cherrypy
creating build/bdist.linux-x86_64/wheel/cherrypy/scaffold
copying build/lib/cherrypy/scaffold/site.conf -> build/bdist.linux-x86_64/wheel/cherrypy/scaffold
creating build/bdist.linux-x86_64/wheel/cherrypy/scaffold/static
copying build/lib/cherrypy/scaffold/static/made_with_cherrypy_small.png -> build/bdist.linux-x86_64/wheel/cherrypy/scaffold/static
copying build/lib/cherrypy/scaffold/example.conf -> build/bdist.linux-x86_64/wheel/cherrypy/scaffold
copying build/lib/cherrypy/scaffold/apache-fcgi.conf -> build/bdist.linux-x86_64/wheel/cherrypy/scaffold
copying build/lib/cherrypy/scaffold/__init__.py -> build/bdist.linux-x86_64/wheel/cherrypy/scaffold
creating build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/tutorial/custom_error.html -> build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/tutorial/README.rst -> build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/tutorial/tut01_helloworld.py -> build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/tutorial/tut08_generators_and_yield.py -> build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/tutorial/tutorial.conf -> build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/tutorial/pdf_file.pdf -> build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/tutorial/tut10_http_errors.py -> build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/tutorial/__init__.py -> build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/tutorial/tut04_complex_site.py -> build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/tutorial/tut03_get_and_post.py -> build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/tutorial/tut07_sessions.py -> build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/tutorial/tut02_expose_methods.py -> build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/tutorial/tut09_files.py -> build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/tutorial/tut05_derived_objects.py -> build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/tutorial/tut06_default_method.py -> build/bdist.linux-x86_64/wheel/cherrypy/tutorial
copying build/lib/cherrypy/_cpnative_server.py -> build/bdist.linux-x86_64/wheel/cherrypy
running install_egg_info
Copying CherryPy.egg-info to build/bdist.linux-x86_64/wheel/CherryPy-11.0.0-py2.7.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/CherryPy-11.0.0.dist-info/WHEEL
creating '/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/dist/CherryPy-11.0.0-py2.py3-none-any.whl' and adding '.' to it
adding 'cherrypy/__init__.py'
adding 'cherrypy/__main__.py'
adding 'cherrypy/_cpchecker.py'
adding 'cherrypy/_cpcompat.py'
adding 'cherrypy/_cpconfig.py'
adding 'cherrypy/_cpdispatch.py'
adding 'cherrypy/_cperror.py'
adding 'cherrypy/_cplogging.py'
adding 'cherrypy/_cpmodpy.py'
adding 'cherrypy/_cpnative_server.py'
adding 'cherrypy/_cpreqbody.py'
adding 'cherrypy/_cprequest.py'
adding 'cherrypy/_cpserver.py'
adding 'cherrypy/_cptools.py'
adding 'cherrypy/_cptree.py'
adding 'cherrypy/_cpwsgi.py'
adding 'cherrypy/_cpwsgi_server.py'
adding 'cherrypy/_helper.py'
adding 'cherrypy/daemon.py'
adding 'cherrypy/favicon.ico'
adding 'cherrypy/lib/__init__.py'
adding 'cherrypy/lib/auth.py'
adding 'cherrypy/lib/auth_basic.py'
adding 'cherrypy/lib/auth_digest.py'
adding 'cherrypy/lib/caching.py'
adding 'cherrypy/lib/covercp.py'
adding 'cherrypy/lib/cpstats.py'
adding 'cherrypy/lib/cptools.py'
adding 'cherrypy/lib/encoding.py'
adding 'cherrypy/lib/gctools.py'
adding 'cherrypy/lib/httpauth.py'
adding 'cherrypy/lib/httputil.py'
adding 'cherrypy/lib/jsontools.py'
adding 'cherrypy/lib/lockfile.py'
adding 'cherrypy/lib/locking.py'
adding 'cherrypy/lib/profiler.py'
adding 'cherrypy/lib/reprconf.py'
adding 'cherrypy/lib/sessions.py'
adding 'cherrypy/lib/static.py'
adding 'cherrypy/lib/xmlrpcutil.py'
adding 'cherrypy/process/__init__.py'
adding 'cherrypy/process/plugins.py'
adding 'cherrypy/process/servers.py'
adding 'cherrypy/process/win32.py'
adding 'cherrypy/process/wspbus.py'
adding 'cherrypy/scaffold/__init__.py'
adding 'cherrypy/scaffold/apache-fcgi.conf'
adding 'cherrypy/scaffold/example.conf'
adding 'cherrypy/scaffold/site.conf'
adding 'cherrypy/scaffold/static/made_with_cherrypy_small.png'
adding 'cherrypy/test/__init__.py'
adding 'cherrypy/test/_test_decorators.py'
adding 'cherrypy/test/_test_states_demo.py'
adding 'cherrypy/test/benchmark.py'
adding 'cherrypy/test/checkerdemo.py'
adding 'cherrypy/test/fastcgi.conf'
adding 'cherrypy/test/fcgi.conf'
adding 'cherrypy/test/helper.py'
adding 'cherrypy/test/logtest.py'
adding 'cherrypy/test/modfastcgi.py'
adding 'cherrypy/test/modfcgid.py'
adding 'cherrypy/test/modpy.py'
adding 'cherrypy/test/modwsgi.py'
adding 'cherrypy/test/sessiondemo.py'
adding 'cherrypy/test/style.css'
adding 'cherrypy/test/test.pem'
adding 'cherrypy/test/test_auth_basic.py'
adding 'cherrypy/test/test_auth_digest.py'
adding 'cherrypy/test/test_bus.py'
adding 'cherrypy/test/test_caching.py'
adding 'cherrypy/test/test_compat.py'
adding 'cherrypy/test/test_config.py'
adding 'cherrypy/test/test_config_server.py'
adding 'cherrypy/test/test_conn.py'
adding 'cherrypy/test/test_core.py'
adding 'cherrypy/test/test_dynamicobjectmapping.py'
adding 'cherrypy/test/test_encoding.py'
adding 'cherrypy/test/test_etags.py'
adding 'cherrypy/test/test_http.py'
adding 'cherrypy/test/test_httpauth.py'
adding 'cherrypy/test/test_httplib.py'
adding 'cherrypy/test/test_iterator.py'
adding 'cherrypy/test/test_json.py'
adding 'cherrypy/test/test_logging.py'
adding 'cherrypy/test/test_mime.py'
adding 'cherrypy/test/test_misc_tools.py'
adding 'cherrypy/test/test_objectmapping.py'
adding 'cherrypy/test/test_params.py'
adding 'cherrypy/test/test_proxy.py'
adding 'cherrypy/test/test_refleaks.py'
adding 'cherrypy/test/test_request_obj.py'
adding 'cherrypy/test/test_routes.py'
adding 'cherrypy/test/test_session.py'
adding 'cherrypy/test/test_sessionauthenticate.py'
adding 'cherrypy/test/test_static.py'
adding 'cherrypy/test/test_tools.py'
adding 'cherrypy/test/test_tutorials.py'
adding 'cherrypy/test/test_virtualhost.py'
adding 'cherrypy/test/test_wsgi_ns.py'
adding 'cherrypy/test/test_wsgi_unix_socket.py'
adding 'cherrypy/test/test_wsgi_vhost.py'
adding 'cherrypy/test/test_xmlrpc.py'
adding 'cherrypy/test/webtest.py'
adding 'cherrypy/test/static/404.html'
adding 'cherrypy/test/static/dirback.jpg'
adding 'cherrypy/test/static/index.html'
adding 'cherrypy/tutorial/README.rst'
adding 'cherrypy/tutorial/__init__.py'
adding 'cherrypy/tutorial/custom_error.html'
adding 'cherrypy/tutorial/pdf_file.pdf'
adding 'cherrypy/tutorial/tut01_helloworld.py'
adding 'cherrypy/tutorial/tut02_expose_methods.py'
adding 'cherrypy/tutorial/tut03_get_and_post.py'
adding 'cherrypy/tutorial/tut04_complex_site.py'
adding 'cherrypy/tutorial/tut05_derived_objects.py'
adding 'cherrypy/tutorial/tut06_default_method.py'
adding 'cherrypy/tutorial/tut07_sessions.py'
adding 'cherrypy/tutorial/tut09_files.py'
adding 'cherrypy/tutorial/tut10_http_errors.py'
adding 'cherrypy/tutorial/tutorial.conf'
adding 'CherryPy-11.0.0.dist-info/DESCRIPTION.rst'
adding 'CherryPy-11.0.0.dist-info/metadata.json'
adding 'CherryPy-11.0.0.dist-info/top_level.txt'
adding 'CherryPy-11.0.0.dist-info/WHEEL'
adding 'CherryPy-11.0.0.dist-info/METADATA'
adding 'CherryPy-11.0.0.dist-info/RECORD'
installing
/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/dist /tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0
Processing ./CherryPy-11.0.0-py2.py3-none-any.whl
Requirement already satisfied: six in /nix/store/z7habk3rwxwg5hndfmzwr9zn3ssshva4-python2.7-six-1.11.0/lib/python2.7/site-packages (from CherryPy==11.0.0)
Requirement already satisfied: cheroot>=5.2.0 in /nix/store/bzs5dgavlvfn3xmhdgfjny12sl3bcvk4-python2.7-cheroot-5.8.3/lib/python2.7/site-packages (from CherryPy==11.0.0)
Requirement already satisfied: tempora>=1.8 in /nix/store/apss9h43k8maz5bkhqlz4ssqmlw76kwc-python2.7-tempora-1.9/lib/python2.7/site-packages (from portend>=2.1.1->CherryPy==11.0.0)
Requirement already satisfied: pytz in /nix/store/yc7qsvz5z1w0y8i7g50v6vgpzgq7nvix-python2.7-pytz-2017.2/lib/python2.7/site-packages (from tempora>=1.8->portend>=2.1.1->CherryPy==11.0.0)
Installing collected packages: CherryPy
Successfully installed CherryPy-11.0.0
/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pzacqfzfdhvc7ih1paqhjc0i4c6h88s1-python2.7-CherryPy-11.0.0
stripping (with flags -S) in /nix/store/pzacqfzfdhvc7ih1paqhjc0i4c6h88s1-python2.7-CherryPy-11.0.0/lib  /nix/store/pzacqfzfdhvc7ih1paqhjc0i4c6h88s1-python2.7-CherryPy-11.0.0/bin 
patching script interpreter paths in /nix/store/pzacqfzfdhvc7ih1paqhjc0i4c6h88s1-python2.7-CherryPy-11.0.0
checking for references to /tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0 in /nix/store/pzacqfzfdhvc7ih1paqhjc0i4c6h88s1-python2.7-CherryPy-11.0.0...
wrapping `/nix/store/pzacqfzfdhvc7ih1paqhjc0i4c6h88s1-python2.7-CherryPy-11.0.0/bin/cherryd'...
running install tests
running test
running egg_info
writing requirements to CherryPy.egg-info/requires.txt
writing CherryPy.egg-info/PKG-INFO
writing top-level names to CherryPy.egg-info/top_level.txt
writing dependency_links to CherryPy.egg-info/dependency_links.txt
writing entry points to CherryPy.egg-info/entry_points.txt
reading manifest file 'CherryPy.egg-info/SOURCES.txt'
writing manifest file 'CherryPy.egg-info/SOURCES.txt'
running build_ext
test_Routes_Dispatch (cherrypy.test.test_routes.RoutesDispatchTest)
Check that routes package based URI dispatching works correctly. ... ERROR
test_gc (cherrypy.test.test_routes.RoutesDispatchTest) ... ok
testVirtualHost (cherrypy.test.test_virtualhost.VirtualHostTest) ... ERROR
test_gc (cherrypy.test.test_virtualhost.VirtualHostTest) ... ok
test_04_pure_wsgi (cherrypy.test.test_wsgiapps.WSGIGraftTests) ... ERROR
test_05_wrapped_cp_app (cherrypy.test.test_wsgiapps.WSGIGraftTests) ... ERROR
test_06_empty_string_app (cherrypy.test.test_wsgiapps.WSGIGraftTests) ... ERROR
test_gc (cherrypy.test.test_wsgiapps.WSGIGraftTests) ... ok
test_pipeline (cherrypy.test.test_wsgi_ns.WSGI_Namespace_Test) ... ERROR
test_gc (cherrypy.test.test_wsgi_ns.WSGI_Namespace_Test) ... ok
testAbsoluteURIPathInfo (cherrypy.test.test_request_obj.RequestObjectTests) ... ERROR
testEmptyThreadlocals (cherrypy.test.test_request_obj.RequestObjectTests) ... ERROR
testErrorHandling (cherrypy.test.test_request_obj.RequestObjectTests) ... ERROR
testExpect (cherrypy.test.test_request_obj.RequestObjectTests) ... ERROR
testHeaderElements (cherrypy.test.test_request_obj.RequestObjectTests) ... ERROR
testParamErrors (cherrypy.test.test_request_obj.RequestObjectTests) ... ERROR
testParams (cherrypy.test.test_request_obj.RequestObjectTests) ... ERROR
testRelativeURIPathInfo (cherrypy.test.test_request_obj.RequestObjectTests) ... ERROR
test_CONNECT_method (cherrypy.test.test_request_obj.RequestObjectTests) ... ERROR
test_basic_HTTPMethods (cherrypy.test.test_request_obj.RequestObjectTests) ... ERROR
test_encoded_headers (cherrypy.test.test_request_obj.RequestObjectTests) ... ERROR
test_header_presence (cherrypy.test.test_request_obj.RequestObjectTests) ... ERROR
test_repeated_headers (cherrypy.test.test_request_obj.RequestObjectTests) ... ERROR
test_scheme (cherrypy.test.test_request_obj.RequestObjectTests) ... ERROR
test_gc (cherrypy.test.test_request_obj.RequestObjectTests) ... ok
test_multipart (cherrypy.test.test_mime.MultipartTest) ... ERROR
test_multipart_form_data (cherrypy.test.test_mime.MultipartTest) ... ERROR
test_gc (cherrypy.test.test_mime.MultipartTest) ... ok
test_Flash_Upload (cherrypy.test.test_mime.SafeMultipartHandlingTest) ... ERROR
test_gc (cherrypy.test.test_mime.SafeMultipartHandlingTest) ... ok
test_login_screen_returns_bytes (cherrypy.test.test_tools.SessionAuthTest) ... ok
testBareHooks (cherrypy.test.test_tools.ToolTests) ... ERROR
testCombinedTools (cherrypy.test.test_tools.ToolTests) ... ERROR
testDecorator (cherrypy.test.test_tools.ToolTests) ... ok
testEndRequestOnDrop (cherrypy.test.test_tools.ToolTests) ... ERROR
testGuaranteedHooks (cherrypy.test.test_tools.ToolTests) ... ERROR
testHandlerWrapperTool (cherrypy.test.test_tools.ToolTests) ... ERROR
testHookErrors (cherrypy.test.test_tools.ToolTests) ... ERROR
testToolWithConfig (cherrypy.test.test_tools.ToolTests) ... ERROR
testWarnToolOn (cherrypy.test.test_tools.ToolTests) ... ok
test_gc (cherrypy.test.test_tools.ToolTests) ... ok
test_call_with_kwargs (cherrypy.test.test_config.CallablesInConfigTest) ... ok
test_call_with_literal_dict (cherrypy.test.test_config.CallablesInConfigTest) ... ok
testConfig (cherrypy.test.test_config.ConfigTests) ... ERROR
testCustomNamespaces (cherrypy.test.test_config.ConfigTests) ... ERROR
testHandlerToolConfigOverride (cherrypy.test.test_config.ConfigTests) ... ERROR
testRespNamespaces (cherrypy.test.test_config.ConfigTests) ... ERROR
testUnrepr (cherrypy.test.test_config.ConfigTests) ... ERROR
test_json_output (cherrypy.test.test_json.JsonTest) ... ERROR
test_gc (cherrypy.test.test_json.JsonTest) ... ok
test_config_errors (cherrypy.test.test_static.StaticTest) ... ERROR
test_gc (cherrypy.test.test_misc_tools.AcceptTest) ... ok
test_threadlocal_garbage (cherrypy.test.test_refleaks.ReferenceTests) ... Exception in thread Thread-3:
    self.send(msg)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 844, in send
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
    self.connect()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
    self.send(msg)
    self.timeout, self.source_address)
    self.run()
    self.timeout, self.source_address)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/socket.py", line 575, in create_connection
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 882, in _send_output
    self.timeout, self.source_address)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/socket.py", line 575, in create_connection
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
    self.connect()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
    self.connect()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 882, in _send_output
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/threading.py", line 754, in run
    self.connect()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
    self.run()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/threading.py", line 801, in __bootstrap_inner
    self.connect()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
    self.timeout, self.source_address)
    self.connect()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
    self.timeout, self.source_address)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
    self.connect()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/test_refleaks.py", line 42, in getpage
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/threading.py", line 754, in run
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 844, in send
    self.connect()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/threading.py", line 801, in __bootstrap_inner
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
    self.timeout, self.source_address)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/socket.py", line 575, in create_connection
    raise err
error: [Errno 111] Connection refused
Exception in thread Thread-23:
Traceback (most recent call last):
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/threading.py", line 801, in __bootstrap_inner
    self.run()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/threading.py", line 754, in run
    self.__target(*self.__args, **self.__kwargs)
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/test_refleaks.py", line 42, in getpage
    c.endheaders()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
    self._send_output(message_body)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 882, in _send_output
    self.send(msg)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 844, in send
    self.connect()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
    self.timeout, self.source_address)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/socket.py", line 575, in create_connection
    raise err
error: [Errno 111] Connection refused

Exception in thread Thread-25:
Traceback (most recent call last):
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/threading.py", line 801, in __bootstrap_inner
    self.run()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/threading.py", line 754, in run
    self.__target(*self.__args, **self.__kwargs)
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/test_refleaks.py", line 42, in getpage
    c.endheaders()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
    self._send_output(message_body)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 882, in _send_output
    self.send(msg)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 844, in send
    self.connect()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
    self.timeout, self.source_address)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/socket.py", line 575, in create_connection
    raise err
error: [Errno 111] Connection refused


Exception in thread Thread-26:
Traceback (most recent call last):
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/threading.py", line 801, in __bootstrap_inner
    self.run()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/threading.py", line 754, in run
    self.__target(*self.__args, **self.__kwargs)
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/test_refleaks.py", line 42, in getpage
    c.endheaders()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
    self._send_output(message_body)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 882, in _send_output
    self.send(msg)
    self.__target(*self.__args, **self.__kwargs)
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/test_refleaks.py", line 42, in getpage
    c.endheaders()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
    self._send_output(message_body)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 882, in _send_output
    self.send(msg)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 844, in send
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/socket.py", line 575, in create_connection
    raise err

Exception in thread Thread-25:
Traceback (most recent call last):
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/threading.py", line 801, in __bootstrap_inner
    self.run()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/threading.py", line 754, in run
    self.__target(*self.__args, **self.__kwargs)
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/test_refleaks.py", line 42, in getpage
    c.endheaders()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
    self._send_output(message_body)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 882, in _send_output
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 844, in send
    self.connect()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
    self.timeout, self.source_address)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/socket.py", line 575, in create_connection
    raise err
error: [Errno 111] Connection refused


Exception in thread Thread-26:
Traceback (most recent call last):
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/threading.py", line 801, in __bootstrap_inner
    self.run()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/threading.py", line 754, in run
    self.__target(*self.__args, **self.__kwargs)
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/test_refleaks.py", line 42, in getpage
    c.endheaders()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 882, in _send_output
    self.send(msg)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 844, in send
    self.connect()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
    self.timeout, self.source_address)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/socket.py", line 575, in create_connection
    raise err
error: [Errno 111] Connection refused

FAIL
test_gc (cherrypy.test.test_refleaks.ReferenceTests) ... ok
testXmlRpc (cherrypy.test.test_xmlrpc.XmlRpcTest) ... ERROR
test_gc (cherrypy.test.test_xmlrpc.XmlRpcTest) ... ok
testCookies (cherrypy.test.test_core.CoreRequestHandlingTest) ... ERROR
testDefaultContentType (cherrypy.test.test_core.CoreRequestHandlingTest) ... ERROR
testFavicon (cherrypy.test.test_core.CoreRequestHandlingTest) ... ERROR
testFlatten (cherrypy.test.test_core.CoreRequestHandlingTest) ... ERROR
testSlashes (cherrypy.test.test_core.CoreRequestHandlingTest) ... ERROR
testStatus (cherrypy.test.test_core.CoreRequestHandlingTest) ... ERROR
test_InternalRedirect (cherrypy.test.test_core.CoreRequestHandlingTest) ... ERROR
test_cherrypy_url (cherrypy.test.test_core.CoreRequestHandlingTest) ... ERROR
test_expose_decorator (cherrypy.test.test_core.CoreRequestHandlingTest) ... ERROR
test_multiple_headers (cherrypy.test.test_core.CoreRequestHandlingTest) ... ERROR
test_on_end_resource_status (cherrypy.test.test_core.CoreRequestHandlingTest) ... ERROR
test_redirect_with_unicode (cherrypy.test.test_core.CoreRequestHandlingTest) ... ok
test_redirect_with_xss (cherrypy.test.test_core.CoreRequestHandlingTest)
A redirect to a URL with HTML injected should result in page contents escaped. ... ERROR
test_gc (cherrypy.test.test_core.CoreRequestHandlingTest) ... ok
test_contextmanager (cherrypy.test.test_core.ErrorTests) ... ERROR
test_start_response_error (cherrypy.test.test_core.ErrorTests) ... ERROR
test_gc (cherrypy.test.test_core.ErrorTests) ... ok
testSessionAuthenticate (cherrypy.test.test_sessionauthenticate.SessionAuthenticateTest) ... ERROR
test_gc (cherrypy.test.test_sessionauthenticate.SessionAuthenticateTest) ... ok
testBasic (cherrypy.test.test_auth_basic.BasicAuthTest) ... ERROR
testBasic2 (cherrypy.test.test_auth_basic.BasicAuthTest) ... ERROR
testPublic (cherrypy.test.test_auth_basic.BasicAuthTest) ... ERROR
test_gc (cherrypy.test.test_auth_basic.BasicAuthTest) ... ok
testBasic (cherrypy.test.test_httpauth.HTTPAuthTest) ... ERROR
testBasic2 (cherrypy.test.test_httpauth.HTTPAuthTest) ... ERROR
testDigest (cherrypy.test.test_httpauth.HTTPAuthTest) ... ERROR
testPublic (cherrypy.test.test_httpauth.HTTPAuthTest) ... ERROR
test_gc (cherrypy.test.test_httpauth.HTTPAuthTest) ... ok
test_urljoin (cherrypy.test.test_httplib.UtilityTests) ... ok
testAdditionalServers (cherrypy.test.test_config_server.ServerConfigTests) ... ERROR
testBasicConfig (cherrypy.test.test_config_server.ServerConfigTests) ... ERROR
testMaxRequestSize (cherrypy.test.test_config_server.ServerConfigTests) ... ERROR
testMaxRequestSizePerHandler (cherrypy.test.test_config_server.ServerConfigTests) ... ERROR
test_gc (cherrypy.test.test_config_server.ServerConfigTests) ... ok
test_error (cherrypy.test.test_params.ParamsTest) ... ERROR
test_pass (cherrypy.test.test_params.ParamsTest) ... ERROR
test_syntax (cherrypy.test.test_params.ParamsTest) ... ERROR
test_gc (cherrypy.test.test_params.ParamsTest) ... ok
testExpose (cherrypy.test.test_objectmapping.ObjectMappingTest) ... ERROR
testKeywords (cherrypy.test.test_objectmapping.ObjectMappingTest) ... ERROR
testMethodDispatch (cherrypy.test.test_objectmapping.ObjectMappingTest) ... ERROR
testObjectMapping (cherrypy.test.test_objectmapping.ObjectMappingTest) ... ERROR
testPositionalParams (cherrypy.test.test_objectmapping.ObjectMappingTest) ... ERROR
testTreeMounting (cherrypy.test.test_objectmapping.ObjectMappingTest) ... ERROR
test_redir_using_url (cherrypy.test.test_objectmapping.ObjectMappingTest) ... ERROR
test_translate (cherrypy.test.test_objectmapping.ObjectMappingTest) ... ERROR
test_gc (cherrypy.test.test_objectmapping.ObjectMappingTest) ... ok
test_internal_error (cherrypy.test.test_wsgi_unix_socket.WSGI_UnixSocket_Test) ... ERROR
test_not_found (cherrypy.test.test_wsgi_unix_socket.WSGI_UnixSocket_Test) ... ERROR
test_simple_request (cherrypy.test.test_wsgi_unix_socket.WSGI_UnixSocket_Test) ... ERROR
test_gc (cherrypy.test.test_wsgi_unix_socket.WSGI_UnixSocket_Test) ... ok
testDigest (cherrypy.test.test_auth_digest.DigestAuthTest) ... ERROR
testPublic (cherrypy.test.test_auth_digest.DigestAuthTest) ... ERROR
test_gc (cherrypy.test.test_auth_digest.DigestAuthTest) ... ok
test_daemonize (cherrypy.test.test_states.PluginTests) ... ok
test_gc (cherrypy.test.test_states.PluginTests) ... ok
test_0_NormalStateFlow (cherrypy.test.test_states.ServerStateTests) ... [22/Dec/2017:15:58:09] ENGINE Bus STOPPING
[22/Dec/2017:15:58:09] ENGINE HTTP Server None already shut down
[22/Dec/2017:15:58:09] ENGINE No thread running for None.
[22/Dec/2017:15:58:09] ENGINE No thread running for None.
[22/Dec/2017:15:58:09] ENGINE Bus STOPPED
FAIL
test_1_Restart (cherrypy.test.test_states.ServerStateTests) ... [22/Dec/2017:15:58:09] ENGINE Serving on http://127.0.0.1:8080
[22/Dec/2017:15:58:09] ENGINE Bus STARTING
CherryPy Checker:
The Application mounted at '/somewhere' has an empty config.

[22/Dec/2017:15:58:09] ENGINE Started monitor thread 'Autoreloader'.
[22/Dec/2017:15:58:09] ENGINE Started monitor thread '_TimeoutMonitor'.
[22/Dec/2017:15:58:09] ENGINE Already serving on http://127.0.0.1:8080
[22/Dec/2017:15:58:09] ENGINE Bus STARTED
FAIL
test_2_KeyboardInterrupt (cherrypy.test.test_states.ServerStateTests) ... [22/Dec/2017:15:58:09] ENGINE Bus STARTING
[22/Dec/2017:15:58:09] ENGINE Monitor thread 'Autoreloader' already started.
[22/Dec/2017:15:58:09] ENGINE Monitor thread '_TimeoutMonitor' already started.
[22/Dec/2017:15:58:09] ENGINE Already serving on http://127.0.0.1:8080
[22/Dec/2017:15:58:09] ENGINE Bus STARTED
[22/Dec/2017:15:58:09] ENGINE Already serving on http://127.0.0.1:8080
ERROR
test_3_Deadlocks (cherrypy.test.test_states.ServerStateTests) ... [22/Dec/2017:15:58:09] ENGINE Bus STARTING
CherryPy Checker:
The config entry 'response.timeout' in section 'response.timeout' is of type 'float', which does not match the expected type 'int'.

[22/Dec/2017:15:58:09] ENGINE Monitor thread 'Autoreloader' already started.
[22/Dec/2017:15:58:09] ENGINE Already serving on http://127.0.0.1:8080
[22/Dec/2017:15:58:09] ENGINE Bus STARTED
[22/Dec/2017:15:58:09] ENGINE Already serving on http://127.0.0.1:8080
[22/Dec/2017:15:58:14] ENGINE Bus STOPPING
[22/Dec/2017:15:58:14] ENGINE HTTP Server cherrypy._cpwsgi_server.CPWSGIServer(('127.0.0.1', 8080)) shut down
[22/Dec/2017:15:58:14] ENGINE Stopped thread 'Autoreloader'.
[22/Dec/2017:15:58:14] ENGINE Stopped thread '_TimeoutMonitor'.
[22/Dec/2017:15:58:14] ENGINE Bus STOPPED
[22/Dec/2017:15:58:14] ENGINE Bus EXITING
[22/Dec/2017:15:58:14] ENGINE Bus EXITED
ERROR
test_gc (cherrypy.test.test_states.ServerStateTests) ... ok
test_gc (cherrypy.test.test_conn.ConnectionCloseTests) ... ok
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
    self.timeout, self.source_address)
    raise_subcls)
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/helper.py", line 326, in skip
    protocol, raise_subcls)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
    protocol, raise_subcls)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/webtest.py", line 279, in getPage
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/socket.py", line 575, in create_connection
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/webtest.py", line 559, in openURL
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
======================================================================
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 882, in _send_output
----------------------------------------------------------------------
ERROR: test_0_Session (cherrypy.test.test_session.SessionTest)
    self.send(msg)
----------------------------------------------------------------------
    self.connect()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/socket.py", line 575, in create_connection
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/webtest.py", line 279, in getPage
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/socket.py", line 575, in create_connection
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/webtest.py", line 279, in getPage
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/test_static.py", line 356, in test_file_stream_deadlock
error: [Errno 111] Connection refused
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/webtest.py", line 559, in openURL
Traceback (most recent call last):
    self.connect()
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/helper.py", line 323, in getPage
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
    protocol, raise_subcls)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/socket.py", line 575, in create_connection
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/webtest.py", line 559, in openURL
error: [Errno 111] Connection refused
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders

    conn.endheaders()

  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
----------------------------------------------------------------------
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 844, in send
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/helper.py", line 323, in getPage
    self.connect()
    protocol, raise_subcls)
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/webtest.py", line 279, in getPage
    raise_subcls)
error: [Errno 111] Connection refused
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 924, in putrequest
ERROR: testPublic (cherrypy.test.test_auth_digest.DigestAuthTest)
    self.connect()
    raise_subcls)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/socket.py", line 575, in create_connection
    conn.endheaders()
======================================================================
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/webtest.py", line 218, in get_conn
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/webtest.py", line 237, in set_persistent
    self.set_persistent(on)
    self.timeout, self.source_address)
======================================================================
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/webtest.py", line 237, in set_persistent
----------------------------------------------------------------------
    conn.endheaders()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
    self._send_output(message_body)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 882, in _send_output
    self.send(msg)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 844, in send
    self.connect()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
    self.timeout, self.source_address)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/socket.py", line 575, in create_connection
    raise err
error: [Errno 111] Connection refused

======================================================================
ERROR: testTracebacks (cherrypy.test.test_logging.ErrorLogTests)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/test_logging.py", line 172, in testTracebacks
    self.getPage('/error')
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/helper.py", line 323, in getPage
    protocol, raise_subcls)
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/webtest.py", line 279, in getPage
    raise_subcls)
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/webtest.py", line 559, in openURL
    conn.endheaders()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 1038, in endheaders
    self._send_output(message_body)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 882, in _send_output
    self.send(msg)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 844, in send
    self.connect()
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/httplib.py", line 821, in connect
    self.timeout, self.source_address)
  File "/nix/store/i4hbl41kbig9ig42ac9g74zwrnhisdmd-python-2.7.14/lib/python2.7/socket.py", line 575, in create_connection
    raise err
error: [Errno 111] Connection refused

======================================================================
FAIL: test_threadlocal_garbage (cherrypy.test.test_refleaks.ReferenceTests)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/test_refleaks.py", line 64, in test_threadlocal_garbage
    self.assertEqual(next(success), ITERATIONS)
AssertionError: 0 != 25

======================================================================
FAIL: test_0_NormalStateFlow (cherrypy.test.test_states.ServerStateTests)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/test_states.py", line 106, in test_0_NormalStateFlow
    self.assertEqual(db_connection.startcount, 1)
AssertionError: 0 != 1

======================================================================
FAIL: test_1_Restart (cherrypy.test.test_states.ServerStateTests)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python2.7-CherryPy-11.0.0.drv-0/CherryPy-11.0.0/cherrypy/test/test_states.py", line 149, in test_1_Restart
    self.assertEqual(db_connection.running, True)
AssertionError: False != True

----------------------------------------------------------------------
Ran 245 tests in 689.588s

FAILED (failures=3, errors=168)
Test failed: <unittest.runner.TextTestResult run=245 errors=168 failures=3>
error: Test failed: <unittest.runner.TextTestResult run=245 errors=168 failures=3>
builder for ‘/nix/store/k58wlp1ckaj45xwqkk9l94wcl2hkcn36-python2.7-CherryPy-11.0.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/0kmps0ckrd21n0dpdg0rj79zdm0k26m7-FlexGet-2.10.82.drv’: 1 dependencies couldn't be built
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 18.03pre121840.7d27f25582b (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(hyper): `""`
 - channels(root): `"nixos-18.03pre123364.fa2f609c7e7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32982
