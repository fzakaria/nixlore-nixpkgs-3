From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.gevent broken since upgrading to Python 2.7.9
Date: Sun, 08 Mar 2015 23:02:52 +0000
Message-ID: <5782.c77780675@nixpkgs.nixlore.dev>
In-Reply-To: <5782@nixpkgs.nixlore.dev>
References: <5782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5782#issuecomment-77780675
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing what I think is the same failure even with 0e0bc3a (in docker-registry in my case):
```
2015-03-08 15:59:41 [9459] [ERROR] Exception in worker process:
Traceback (most recent call last):
  File "/nix/store/j1i27ibyb65lp3ll6z1lqjgkhi31gvmi-python2.7-gunicorn-19.1.0/lib/python2.7/site-packages/gunicorn/arbiter.py", line 507, in spawn_worker
    worker.init_process()
  File "/nix/store/j1i27ibyb65lp3ll6z1lqjgkhi31gvmi-python2.7-gunicorn-19.1.0/lib/python2.7/site-packages/gunicorn/workers/ggevent.py", line 193, in init_process
    super(GeventWorker, self).init_process()
  File "/nix/store/j1i27ibyb65lp3ll6z1lqjgkhi31gvmi-python2.7-gunicorn-19.1.0/lib/python2.7/site-packages/gunicorn/workers/base.py", line 114, in init_process
    self.wsgi = self.app.wsgi()
  File "/nix/store/j1i27ibyb65lp3ll6z1lqjgkhi31gvmi-python2.7-gunicorn-19.1.0/lib/python2.7/site-packages/gunicorn/app/base.py", line 66, in wsgi
    self.callable = self.load()
  File "/nix/store/j1i27ibyb65lp3ll6z1lqjgkhi31gvmi-python2.7-gunicorn-19.1.0/lib/python2.7/site-packages/gunicorn/app/wsgiapp.py", line 65, in load
    return self.load_wsgiapp()
  File "/nix/store/j1i27ibyb65lp3ll6z1lqjgkhi31gvmi-python2.7-gunicorn-19.1.0/lib/python2.7/site-packages/gunicorn/app/wsgiapp.py", line 52, in load_wsgiapp
    return util.import_app(self.app_uri)
  File "/nix/store/j1i27ibyb65lp3ll6z1lqjgkhi31gvmi-python2.7-gunicorn-19.1.0/lib/python2.7/site-packages/gunicorn/util.py", line 356, in import_app
    __import__(module)
  File "/nix/store/1g8dd8dzk84qvipkq8j6p4fpflmb7zw7-python2.7-docker-registry-0.9.1/lib/python2.7/site-packages/docker_registry/wsgi.py", line 20, in <module>
    from .tags import *  # noqa
  File "/nix/store/1g8dd8dzk84qvipkq8j6p4fpflmb7zw7-python2.7-docker-registry-0.9.1/lib/python2.7/site-packages/docker_registry/tags.py", line 22, in <module>
    store = storage.load()
  File "/nix/store/1g8dd8dzk84qvipkq8j6p4fpflmb7zw7-python2.7-docker-registry-0.9.1/lib/python2.7/site-packages/docker_registry/storage/__init__.py", line 38, in load
    config=cfg)
  File "/nix/store/1g8dd8dzk84qvipkq8j6p4fpflmb7zw7-python2.7-docker-registry-0.9.1/lib/python2.7/site-packages/docker_registry/drivers/s3.py", line 72, in __init__
    super(Storage, self).__init__(path, config)
  File "/nix/store/k7pgfqiiryf1m5wp70yji3sm1fkh3sz4-python2.7-docker-registry-core-2.0.3/lib/python2.7/site-packages/docker_registry/core/boto.py", line 134, in __init__
    self._config.boto_bucket)
  File "/nix/store/v8fjkyj5ww1696n4c3z7gma547vs5xwf-python2.7-boto-2.36.0/lib/python2.7/site-packages/boto/s3/connection.py", line 502, in get_bucket
    return self.head_bucket(bucket_name, headers=headers)
  File "/nix/store/v8fjkyj5ww1696n4c3z7gma547vs5xwf-python2.7-boto-2.36.0/lib/python2.7/site-packages/boto/s3/connection.py", line 521, in head_bucket
    response = self.make_request('HEAD', bucket_name, headers=headers)
  File "/nix/store/v8fjkyj5ww1696n4c3z7gma547vs5xwf-python2.7-boto-2.36.0/lib/python2.7/site-packages/boto/s3/connection.py", line 664, in make_request
    retry_handler=retry_handler
  File "/nix/store/v8fjkyj5ww1696n4c3z7gma547vs5xwf-python2.7-boto-2.36.0/lib/python2.7/site-packages/boto/connection.py", line 1070, in make_request
    retry_handler=retry_handler)
  File "/nix/store/v8fjkyj5ww1696n4c3z7gma547vs5xwf-python2.7-boto-2.36.0/lib/python2.7/site-packages/boto/connection.py", line 942, in _mexe
    request.body, request.headers)
  File "/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/httplib.py", line 1001, in request
    self._send_request(method, url, body, headers)
  File "/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/httplib.py", line 1035, in _send_request
    self.endheaders(body)
  File "/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/httplib.py", line 997, in endheaders
    self._send_output(message_body)
  File "/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/httplib.py", line 850, in _send_output
    self.send(msg)
  File "/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/httplib.py", line 812, in send
    self.connect()
  File "/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/httplib.py", line 1212, in connect
    server_hostname=server_hostname)
  File "/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/ssl.py", line 350, in wrap_socket
    _context=self)
TypeError: __init__() got an unexpected keyword argument 'server_hostname'
Traceback (most recent call last):
  File "/nix/store/j1i27ibyb65lp3ll6z1lqjgkhi31gvmi-python2.7-gunicorn-19.1.0/lib/python2.7/site-packages/gunicorn/arbiter.py", line 507, in spawn_worker
    worker.init_process()
  File "/nix/store/j1i27ibyb65lp3ll6z1lqjgkhi31gvmi-python2.7-gunicorn-19.1.0/lib/python2.7/site-packages/gunicorn/workers/ggevent.py", line 193, in init_process
    super(GeventWorker, self).init_process()
  File "/nix/store/j1i27ibyb65lp3ll6z1lqjgkhi31gvmi-python2.7-gunicorn-19.1.0/lib/python2.7/site-packages/gunicorn/workers/base.py", line 114, in init_process
    self.wsgi = self.app.wsgi()
  File "/nix/store/j1i27ibyb65lp3ll6z1lqjgkhi31gvmi-python2.7-gunicorn-19.1.0/lib/python2.7/site-packages/gunicorn/app/base.py", line 66, in wsgi
    self.callable = self.load()
  File "/nix/store/j1i27ibyb65lp3ll6z1lqjgkhi31gvmi-python2.7-gunicorn-19.1.0/lib/python2.7/site-packages/gunicorn/app/wsgiapp.py", line 65, in load
    return self.load_wsgiapp()
  File "/nix/store/j1i27ibyb65lp3ll6z1lqjgkhi31gvmi-python2.7-gunicorn-19.1.0/lib/python2.7/site-packages/gunicorn/app/wsgiapp.py", line 52, in load_wsgiapp
    return util.import_app(self.app_uri)
  File "/nix/store/j1i27ibyb65lp3ll6z1lqjgkhi31gvmi-python2.7-gunicorn-19.1.0/lib/python2.7/site-packages/gunicorn/util.py", line 356, in import_app
    __import__(module)
  File "/nix/store/1g8dd8dzk84qvipkq8j6p4fpflmb7zw7-python2.7-docker-registry-0.9.1/lib/python2.7/site-packages/docker_registry/wsgi.py", line 20, in <module>
    from .tags import *  # noqa
  File "/nix/store/1g8dd8dzk84qvipkq8j6p4fpflmb7zw7-python2.7-docker-registry-0.9.1/lib/python2.7/site-packages/docker_registry/tags.py", line 22, in <module>
    store = storage.load()
  File "/nix/store/1g8dd8dzk84qvipkq8j6p4fpflmb7zw7-python2.7-docker-registry-0.9.1/lib/python2.7/site-packages/docker_registry/storage/__init__.py", line 38, in load
    config=cfg)
  File "/nix/store/1g8dd8dzk84qvipkq8j6p4fpflmb7zw7-python2.7-docker-registry-0.9.1/lib/python2.7/site-packages/docker_registry/drivers/s3.py", line 72, in __init__
    super(Storage, self).__init__(path, config)
  File "/nix/store/k7pgfqiiryf1m5wp70yji3sm1fkh3sz4-python2.7-docker-registry-core-2.0.3/lib/python2.7/site-packages/docker_registry/core/boto.py", line 134, in __init__
    self._config.boto_bucket)
  File "/nix/store/v8fjkyj5ww1696n4c3z7gma547vs5xwf-python2.7-boto-2.36.0/lib/python2.7/site-packages/boto/s3/connection.py", line 502, in get_bucket
    return self.head_bucket(bucket_name, headers=headers)
  File "/nix/store/v8fjkyj5ww1696n4c3z7gma547vs5xwf-python2.7-boto-2.36.0/lib/python2.7/site-packages/boto/s3/connection.py", line 521, in head_bucket
    response = self.make_request('HEAD', bucket_name, headers=headers)
  File "/nix/store/v8fjkyj5ww1696n4c3z7gma547vs5xwf-python2.7-boto-2.36.0/lib/python2.7/site-packages/boto/s3/connection.py", line 664, in make_request
    retry_handler=retry_handler
  File "/nix/store/v8fjkyj5ww1696n4c3z7gma547vs5xwf-python2.7-boto-2.36.0/lib/python2.7/site-packages/boto/connection.py", line 1070, in make_request
    retry_handler=retry_handler)
  File "/nix/store/v8fjkyj5ww1696n4c3z7gma547vs5xwf-python2.7-boto-2.36.0/lib/python2.7/site-packages/boto/connection.py", line 942, in _mexe
    request.body, request.headers)
  File "/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/httplib.py", line 1001, in request
    self._send_request(method, url, body, headers)
  File "/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/httplib.py", line 1035, in _send_request
    self.endheaders(body)
  File "/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/httplib.py", line 997, in endheaders
    self._send_output(message_body)
  File "/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/httplib.py", line 850, in _send_output
    self.send(msg)
  File "/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/httplib.py", line 812, in send
    self.connect()
  File "/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/httplib.py", line 1212, in connect
    server_hostname=server_hostname)
  File "/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/ssl.py", line 350, in wrap_socket
    _context=self)
TypeError: __init__() got an unexpected keyword argument 'server_hostname'
```
