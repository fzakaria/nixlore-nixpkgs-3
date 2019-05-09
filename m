From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.24.0 -> 0.25.1
Date: Thu, 09 May 2019 20:09:42 +0000
Message-ID: <61097.c491047741@nixpkgs.nixlore.dev>
In-Reply-To: <61097@nixpkgs.nixlore.dev>
References: <61097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61097#issuecomment-491047741
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that https://github.com/bazelbuild/bazel/commit/6f52fcaa3eec51f465ebb5c6a2c0e1361de821aa adds a new remote dep, `skydoc`. That is pulled in by the tests we run after the build, but it’s not locally available, so bazel tries to download it.

I’m taking a shot at debugging why the tests pull in the skydoc repository, but maybe it is best to disable the tests for now.

Update: I don’t get the same error you are getting, my build runs fine (once I disable the `postInstall` tests).
