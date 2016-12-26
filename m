From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Mon, 26 Dec 2016 01:06:05 +0000
Message-ID: <21416.c269144868@nixpkgs.nixlore.dev>
In-Reply-To: <21416@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#issuecomment-269144868
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the python problems:

I think the crash might have been introduced when we moved to protobuf 2.6 (from 2.5) when we moved to Mesos 1.0.1. With the protobuf 2.6 python bindings, we pass `--cpp_implementation`, which presumably links to the native lib instead of using pure python. (EDIT: this turned out to be false - our python protobuf package is broken and doesn't even include the C extension)

I don't know what the fix is, but I want to try the following:

* Run a build of Mesos without the `--cpp_implementation` flag, just to sanity check things.
* Run a build of Mesos *with* `--cpp_implementation`, but *also* pass `--compile_static_extension`.
