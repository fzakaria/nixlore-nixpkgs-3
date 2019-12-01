From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperopt: init at 0.2.2
Date: Sun, 01 Dec 2019 22:28:52 +0000
Message-ID: <74783.c560167774@nixpkgs.nixlore.dev>
In-Reply-To: <74783@nixpkgs.nixlore.dev>
References: <74783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74783#issuecomment-560167774
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This issue](https://github.com/hyperopt/hyperopt/issues/580) is now solved, however there is still a problem with the tests.

The full log is here: https://gist.github.com/GuillaumeDesforges/9aa019307f05d98065d7f4c6f85f4f21

The main issue seems to be that files that are not `.py` files were not copied for the test. 

```
FileNotFoundError: [Errno 2] No such file or directory: '/build/hyperopt-0.2.2/hyperopt/atpe_models/scaling_model.json'
```

How can I add them to the list of files to copy ?
