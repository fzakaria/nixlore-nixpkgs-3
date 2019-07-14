From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Sun, 14 Jul 2019 16:47:37 +0000
Message-ID: <57033.c511217919@nixpkgs.nixlore.dev>
In-Reply-To: <57033@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#issuecomment-511217919
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~This version works for me! Tested on NixOS with older Chromecast.~ This version did not work for me. It raises an exception when casting videos or casting the screen. Command line for videos:

```
result/bin/mkchromecast --port 8080 --video -i myvideo.mp4
```

Command line for casting screen:

```
result/bin/mkchromecast --port 8080 --video --screencast --resolution 720p
```

```
[2019-07-14 18:48:26,269] ERROR in app: Exception on /stream [GET]
Traceback (most recent call last):
  File "/nix/store/4hn5lqcl115d90xik5v97nj1z246gq7h-python3.7-Flask-1.0.2/lib/python3.7/site-packages/flask/app.py", line 2292, in wsgi_app
    response = self.full_dispatch_request()
  File "/nix/store/4hn5lqcl115d90xik5v97nj1z246gq7h-python3.7-Flask-1.0.2/lib/python3.7/site-packages/flask/app.py", line 1815, in full_dispatch_request
    rv = self.handle_user_exception(e)
  File "/nix/store/4hn5lqcl115d90xik5v97nj1z246gq7h-python3.7-Flask-1.0.2/lib/python3.7/site-packages/flask/app.py", line 1718, in handle_user_exception
    reraise(exc_type, exc_value, tb)
  File "/nix/store/4hn5lqcl115d90xik5v97nj1z246gq7h-python3.7-Flask-1.0.2/lib/python3.7/site-packages/flask/_compat.py", line 35, in reraise
    raise value
  File "/nix/store/4hn5lqcl115d90xik5v97nj1z246gq7h-python3.7-Flask-1.0.2/lib/python3.7/site-packages/flask/app.py", line 1813, in full_dispatch_request
    rv = self.dispatch_request()
  File "/nix/store/4hn5lqcl115d90xik5v97nj1z246gq7h-python3.7-Flask-1.0.2/lib/python3.7/site-packages/flask/app.py", line 1799, in dispatch_request
    return self.view_functions[rule.endpoint](**req.view_args)
  File "/nix/store/1fb58idhqg2904imzcss7jid3nr1f0yn-mkchromecast-0.3.8.1/lib/mkchromecast/video.py", line 225, in stream
    process = Popen(command, stdout=PIPE, bufsize=-1)
  File "/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib/python3.7/subprocess.py", line 775, in __init__
    restore_signals, start_new_session)
  File "/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib/python3.7/subprocess.py", line 1522, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'ffmpeg': 'ffmpeg'
```

Might still be fine for now to init at 0.3.8.1 and hope that a new release will come soonish.

EDIT: After installing ffmpeg into my path it works fine. What I find interesting is that my PR didn't have this problem. I also tried updating pychromecast to 3.2.0, but that resulted in the same exception. I guess this issue was resolved in master (compared to 0.3.8.1). For 0.3.8.1 I'd say adding ffmpeg to the propagated builds is required for this tool to work correctly.
