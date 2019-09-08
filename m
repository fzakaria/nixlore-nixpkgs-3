From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rfc6555: init at 0.0.0
Date: Sun, 08 Sep 2019 10:44:21 +0000
Message-ID: <67936.c529190794@nixpkgs.nixlore.dev>
In-Reply-To: <67936@nixpkgs.nixlore.dev>
References: <67936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67936#issuecomment-529190794
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: Why `doCheck` alone was insufficient, is because it runs `${python.interpreter} setup.py test` per default, but for that a `test_suite` should be defined in `setup.py`. What is done in the upstream repo instead is that they use `tox`to kick-off the tests and run for different "environments" (https://github.com/sethmlarson/rfc6555/blob/master/tox.ini#L8). For our purposes here trying to use tox would have been more complicated than just adjusting the phase.

Thanks.
