From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.gevent broken since upgrading to Python 2.7.9
Date: Tue, 20 Jan 2015 16:25:38 +0000
Message-ID: <5782.c70682889@nixpkgs.nixlore.dev>
In-Reply-To: <5782@nixpkgs.nixlore.dev>
References: <5782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5782#issuecomment-70682889
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I have to retract my Woohoo - still not quite there:

```
[root@api-staging:~]# wal-e backup-list
name    last_modified   expanded_size_bytes wal_segment_backup_start    wal_segment_offset_backup_start wal_segment_backup_stop wal_segment_offset_backup_stop
wal_e.main   CRITICAL MSG: An unprocessed exception has avoided all error handling
        DETAIL: Traceback (most recent call last):
          File "/nix/store/amhzm30gf3wh6hd6flfp620km849nrsa-wal-e-0.6.10/lib/python2.7/site-packages/wal_e/cmd.py", line 368, in main
            backup_cxt.backup_list(query=args.QUERY, detail=args.detail)
          File "/nix/store/amhzm30gf3wh6hd6flfp620km849nrsa-wal-e-0.6.10/lib/python2.7/site-packages/wal_e/operator/s3_operator.py", line 86, in backup_list
            for backup_info in bl_iter:
          File "/nix/store/amhzm30gf3wh6hd6flfp620km849nrsa-wal-e-0.6.10/lib/python2.7/site-packages/wal_e/worker/s3_worker.py", line 572, in __iter__
            for key in bucket.list(prefix=self.layout.basebackups()):
          File "/nix/store/lq02nssmwbqpm9qqgyki2kh1yb0jwcgw-python2.7-boto-2.34.0/lib/python2.7/site-packages/boto/s3/bucketlistresultset.py", line 34, in bucket_lister
            encoding_type=encoding_type)
          File "/nix/store/lq02nssmwbqpm9qqgyki2kh1yb0jwcgw-python2.7-boto-2.34.0/lib/python2.7/site-packages/boto/s3/bucket.py", line 472, in get_all_keys
            '', headers, **params)
          File "/nix/store/lq02nssmwbqpm9qqgyki2kh1yb0jwcgw-python2.7-boto-2.34.0/lib/python2.7/site-packages/boto/s3/bucket.py", line 398, in _get_all
            query_args=query_args)
          File "/nix/store/lq02nssmwbqpm9qqgyki2kh1yb0jwcgw-python2.7-boto-2.34.0/lib/python2.7/site-packages/boto/s3/connection.py", line 664, in make_request
            retry_handler=retry_handler
          File "/nix/store/lq02nssmwbqpm9qqgyki2kh1yb0jwcgw-python2.7-boto-2.34.0/lib/python2.7/site-packages/boto/connection.py", line 1068, in make_request
            retry_handler=retry_handler)
          File "/nix/store/lq02nssmwbqpm9qqgyki2kh1yb0jwcgw-python2.7-boto-2.34.0/lib/python2.7/site-packages/boto/connection.py", line 942, in _mexe
            request.body, request.headers)
          File "/nix/store/nk1hw5c6jzin073difisgi0jfbbrqj7g-python-2.7.9/lib/python2.7/httplib.py", line 1001, in request
            self._send_request(method, url, body, headers)
          File "/nix/store/nk1hw5c6jzin073difisgi0jfbbrqj7g-python-2.7.9/lib/python2.7/httplib.py", line 1035, in _send_request
            self.endheaders(body)
          File "/nix/store/nk1hw5c6jzin073difisgi0jfbbrqj7g-python-2.7.9/lib/python2.7/httplib.py", line 997, in endheaders
            self._send_output(message_body)
          File "/nix/store/nk1hw5c6jzin073difisgi0jfbbrqj7g-python-2.7.9/lib/python2.7/httplib.py", line 850, in _send_output
            self.send(msg)
          File "/nix/store/nk1hw5c6jzin073difisgi0jfbbrqj7g-python-2.7.9/lib/python2.7/httplib.py", line 812, in send
            self.connect()
          File "/nix/store/lq02nssmwbqpm9qqgyki2kh1yb0jwcgw-python2.7-boto-2.34.0/lib/python2.7/site-packages/boto/https_connection.py", line 131, in connect
            ca_certs=self.ca_certs)
          File "/nix/store/amhzm30gf3wh6hd6flfp620km849nrsa-wal-e-0.6.10/lib/python2.7/site-packages/wal_e/cmd.py", line 63, in wrap_socket_monkey
            return original(*args, **kwargs)
          File "/nix/store/42jbbal3x0f8y2g53qg630dlqlx5db14-python2.7-gevent-1.0.1/lib/python2.7/site-packages/gevent/ssl.py", line 382, in wrap_socket
            ciphers=ciphers)
          File "/nix/store/42jbbal3x0f8y2g53qg630dlqlx5db14-python2.7-gevent-1.0.1/lib/python2.7/site-packages/gevent/ssl.py", line 84, in __init__
            ctx = SSLContext(ssl_version)
        NameError: global name 'SSLContext' is not defined

        STRUCTURED: time=2015-01-20T16:10:25.353896-00 pid=10085
```
