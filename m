From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: re-enable networking tests
Date: Sat, 09 May 2020 11:43:46 +0000
Message-ID: <86486.c626163102@nixpkgs.nixlore.dev>
In-Reply-To: <86486@nixpkgs.nixlore.dev>
References: <86486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86486#issuecomment-626163102
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even when removing all the `queue` stuff, I still got the
> Fatal Python error: could not acquire lock for <_io.BufferedWriter name='<stderr>'> at interpreter shutdown, possibly due to daemon threads

So this seems to come from `process_serial_output` being in a separate thread, and the underlying print to stderr.

With all the xml/html log output gone since #87191, I'll give it a try to rework this to make use of Pythons native `logging` framework, which is supposed to be [thread safe](https://docs.python.org/3/library/logging.html#thread-safety).
