From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [WIP] tensorflow: re-enable build from source
Date: Sat, 22 Jun 2019 12:29:25 +0000
Message-ID: <63616.c504661875@nixpkgs.nixlore.dev>
In-Reply-To: <63616@nixpkgs.nixlore.dev>
References: <63616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63616#issuecomment-504661875
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course a mix of perfectionism and sunk-cost fallacy drove me to continue to work on it.

I've included a tf 1.14 update and an update of the dependencies. Turns out the source build for 1.14 works after all, we just have to tell tensorflow not to check the maximum bazel version.

The value of taking some libs from the system is a bit [questionable](https://github.com/tensorflow/tensorflow/pull/20284#issuecomment-504646627), but it's probably the right thing to do anyways.
