From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] fix buildbot
Date: Fri, 08 Mar 2019 15:03:21 +0000
Message-ID: <56447.c470958494@nixpkgs.nixlore.dev>
In-Reply-To: <56447@nixpkgs.nixlore.dev>
References: <56447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56447#issuecomment-470958494
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also not sure if this is caused by version update. Looking at different number of repetition of the output:
```
${PYTHON:-python} -m subunit.run discover -t ./ .  --load-list /build/tmpy7vZIL
running=OS_STDOUT_CAPTURE=${OS_STDOUT_CAPTURE:-1} \
OS_STDERR_CAPTURE=${OS_STDERR_CAPTURE:-1} \
OS_TEST_TIMEOUT=${OS_TEST_TIMEOUT:-60} \
```
I get much fewer of these on my machines and during successful builds on Hydra.
I think this must be a some kind of timeout problem, maybe we could increase those.
